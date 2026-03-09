//
//  Conversation.swift
//  LocalAssistant
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import Foundation
import Observation
import LMKit

struct ConversationModel: Hashable {
    let model: ModelDefinition

    func hash(into hasher: inout Hasher) {
        hasher.combine(model.id)
    }

    static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.model.id == rhs.model.id
    }
}

enum GenerationState: Equatable {
    case thinking
    case generating
}

@MainActor
@Observable
final class Conversation {
    var input: String = ""
    private(set) var generationState: GenerationState?

    let availableModels: [ConversationModel] = ModelDefinition.allCases.map(ConversationModel.init(model:))
    var conversationModel: ConversationModel = .init(model: .default)
    
    private(set) var messages: [Message] = []

    private let session: ModelSession
    private var generationTask: Task<Void, Never>?

    init(session: ModelSession) {
        self.session = session
    }

    func generate() {
        guard !input.isEmpty else { return }

        if let generationTask {
            generationTask.cancel()
            self.generationTask = nil
        }

        let input = self.input
        let messages = self.messages

        generationTask = Task { [weak self, session, conversationModel] in
            let prompt = Prompt(
                id: .init(),
                content: .init(text: input),
                date: .now
            )

            let generationMessages = messages + [.prompt(prompt)]

            self?.input = ""
            self?.messages = generationMessages
            self?.generationState = .thinking

            do {
                let generations = try await session.respondTo(
                    generationMessages,
                    using: conversationModel.model
                )

                for await response in generations {
                    try Task.checkCancellation()
                    guard let self else { return }
                    self.generationState = .generating
                    self.messages = generationMessages + [.response(response)]
                }
            } catch {
                self?.input = input
                self?.messages = messages
            }

            self?.generationState = nil
        }
    }

    func clear() {
        generationTask?.cancel()
        messages = []
        input = ""
        generationState = nil
    }
}
