//
//  ModelResponse.swift
//  LMKit
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import Foundation
import MLXLMCommon

public struct ModelResponse: Sendable, Identifiable {
    public let id: UUID
    public var text: String
    public let date: Date

    public init(id: UUID, text: String, date: Date) {
        self.id = id
        self.text = text
        self.date = date
    }
}
