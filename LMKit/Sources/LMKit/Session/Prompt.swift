//
//  Prompt.swift
//  LMKit
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import Foundation

public struct Prompt: Sendable, Identifiable, Codable {
    public struct Content: Sendable, Codable {
        public let text: String

        public init(text: String) {
            self.text = text
        }
    }

    public let id: UUID
    public let content: Content
    public let date: Date
}

extension Prompt.Content: ExpressibleByStringLiteral {
    public init(stringLiteral value: StringLiteralType) {
        self.init(text: value)
    }
}
