//
//  ModelContainerLoader.swift
//  LMKit
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import Foundation
import MLXLMCommon

public protocol ModelContainerLoader: Sendable {
    func load(
        _ definition: ModelDefinition
    ) async throws -> ModelContainer
}
