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

    private let loader: ModelContainerLoader
    private let configuration: Configuration

    public init(
        loader: ModelContainerLoader,
        configuration: Configuration = .default
    ) {
        self.loader = loader
        self.configuration = configuration
    }

    public func respondTo(
        _ messages: [Message],
        using model: ModelDefinition,
        with options: GenerationOptions
    ) async throws -> AsyncStream<ModelResponse> {
        let container = try await loader.load(model)
        let generations = try await container.perform { context in
            let userInput = UserInput(chat: messages.map { message in
                switch message {
                case .prompt(let prompt):
                    .user(prompt.content.text)
                case .response(let modelResponse):
                    .assistant(modelResponse.text)
                }
            })
            let lmInput = try await context.processor.prepare(input: userInput)
            let parameters = GenerateParameters(
                temperature: options.temperature
            )
            return try generate(input: lmInput, parameters: parameters, context: context)
        }
        return AsyncStream { continuation in
            Task {
                var response = ModelResponse(
                    id: configuration.id(),
                    text: "",
                    date: configuration.date()
                )
                for await generation in generations {
                    switch generation {
                    case .chunk(let text):
                        response.text += text
                    case .info, .toolCall:
                        continue
                    }
                    continuation.yield(response)
                }
            }
        }
    }
}
