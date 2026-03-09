//
//  ModelDefinition.swift
//  LMKit
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import MLXLMCommon

public struct ModelDefinition: Sendable {
    public let name: String
    public let configuration: ModelConfiguration
    public let type: ModelType
}

extension ModelDefinition: Identifiable {
    public var id: String {
        configuration.name
    }
}

extension ModelDefinition: CaseIterable {
    public static let allCases: [ModelDefinition] = [
        .llama3_2_1B_4bit,
        .qwen2_5_1_5b,
        .smolLM_135M_4bit,
        .qwen3_0_6b_4bit,
        .qwen3_1_7b_4bit,
        .qwen3_4b_4bit,
        .qwen3_8b_4bit,
        .acereason_7b_4bit,
        .gemma3n_E2B_it_lm_4bit,
        .gemma3n_E4B_it_lm_4bit,
    ]
}

extension ModelDefinition {
    public static let `default`: ModelDefinition = .llama3_2_1B_4bit
}
