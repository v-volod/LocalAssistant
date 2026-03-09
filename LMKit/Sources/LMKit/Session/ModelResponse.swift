//
//  ModelResponse.swift
//  LMKit
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import Foundation
import MLXLMCommon

public struct ModelResponse: Sendable, Identifiable, Codable {
    public let id: UUID
    public let text: String
    public let date: Date
}
