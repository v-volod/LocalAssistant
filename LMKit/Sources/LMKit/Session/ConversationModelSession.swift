//
//  ConversationModelSession.swift
//  LMKit
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import Foundation
import MLXLMCommon

public final class ConversationModelSession: ModelSession {
    public struct Configuration: Sendable {
        public static let `default` = Self()

        public let id: @Sendable () -> UUID
        public let date: @Sendable () -> Date

        public init(
            id: @Sendable @escaping () -> UUID = { .init() },
            date: @Sendable @escaping () -> Date = { .now }
        ) {
            self.id = id
            self.date = date
        }
    }

    private let model: ModelDefinition
    private let loader: ModelContainerLoader
    private let repository: ModelSessionHistoryRepository
    private let configuration: Configuration

    public init(
        model: ModelDefinition,
        loader: ModelContainerLoader,
        repository: ModelSessionHistoryRepository,
        configuration: Configuration = .default
    ) {
        self.model = model
        self.loader = loader
        self.repository = repository
        self.configuration = configuration
    }

    public func respond(
        _ content: Prompt.Content,
        with options: GenerationOptions
    ) async throws -> AsyncStream<Generation> {
        AsyncStream<Generation> { @Sendable continuation in
            let prompt = Prompt(
                id: configuration.id(),
                content: content,
                date: configuration.date()
            )

            Task { @Sendable in
                let id = configuration.id()
                do {
                    let container = try await loader.load(model)
                    
                    let history = await repository.load()

                    let stream = try await container.perform { context in
                        let messages: [Chat.Message] = [
                            .system(history.instructions)
                        ] + history.entries.map { entry in
                            switch entry {
                            case .prompt(let prompt):
                                .user(prompt.content.text)
                            case .response(let modelResponse):
                                .assistant(modelResponse.text)
                            }
                        } + [
                            .user(prompt.content.text)
                        ]
                        let userInput = UserInput(chat: messages)

                        let lmInput = try await context.processor.prepare(input: userInput)

                        continuation.yield(.prompt(prompt))

                        let parameters = GenerateParameters(
                            temperature: options.temperature
                        )

                        return try generate(
                            input: lmInput, parameters: parameters, context: context)
                    }

                    var partialResponse: String = ""
                    for await generation in stream {
                        guard case let .chunk(responseChunk) = generation else {
                            continue
                        }

                        partialResponse += responseChunk

                        let response = ModelResponse(
                            id: id,
                            text: partialResponse,
                            date: configuration.date()
                        )
                        continuation.yield(.response(response))
                    }
                } catch {
                    continuation.yield(.failure(error))
                }
                continuation.finish()
            }
        }
    }
}
