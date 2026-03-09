//
//  ModelSession.swift
//  LMKit
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import Foundation

public struct GenerationOptions: Sendable {
    public static let `default` = Self(temperature: 0.6)

    public let temperature: Float

    public init(temperature: Float) {
        self.temperature = temperature
    }
}

public protocol ModelSession: Sendable {
    func respondTo(
        _ messages: [Message],
        using model: ModelDefinition,
        with options: GenerationOptions
    ) async throws -> AsyncStream<ModelResponse>
}

extension ModelSession {
    public func respondTo(
        _ messages: [Message],
        using model: ModelDefinition
    ) async throws -> AsyncStream<ModelResponse> {
        try await respondTo(messages, using: model, with: .default)
    }
}
