//
//  ModelSessionHistory.swift
//  LMKit
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import Foundation

public struct ModelSessionHistory: Sendable, Codable {
    public enum Entry: Sendable, Codable {
        case prompt(Prompt)
        case response(ModelResponse)
    }

    public let instructions: String
    public var entries: [Entry]

    public init(instructions: String, entries: [Entry]) {
        self.instructions = instructions
        self.entries = entries
    }
}

extension ModelSessionHistory.Entry: Identifiable {
    public var id: UUID {
        switch self {
        case .prompt(let prompt): prompt.id
        case .response(let modelResponse): modelResponse.id
        }
    }
}
