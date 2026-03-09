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

public enum Generation {
    case prompt(Prompt)
    case response(ModelResponse)
    case failure(Error?)
}

public protocol ModelSession: Sendable {
    func respond(
        _ content: Prompt.Content,
        with options: GenerationOptions
    ) async throws -> AsyncStream<Generation>
}

extension ModelSession {
    public func respond(_ content: Prompt.Content) async throws -> AsyncStream<Generation> {
        try await respond(content, with: .default)
    }
}
