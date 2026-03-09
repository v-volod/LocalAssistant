//
//  Prompt.swift
//  LMKit
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import Foundation

public struct Prompt: Sendable, Identifiable {
    public struct Content: Sendable {
        public let text: String

        public init(text: String) {
            self.text = text
        }
    }

    public let id: UUID
    public let content: Content
    public let date: Date

    public init(id: UUID, content: Content, date: Date) {
        self.id = id
        self.content = content
        self.date = date
    }
}
