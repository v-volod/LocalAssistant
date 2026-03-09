//
//  ModelDefinition+LLMs.swift
//  LMKit
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import MLXLLM

extension ModelDefinition {
    static let llama3_2_1B_4bit = ModelDefinition(
        name: "llama3.2:1b",
        configuration: LLMRegistry.llama3_2_1B_4bit,
        type: .llm
    )
    static let qwen2_5_1_5b = ModelDefinition(
        name: "qwen2.5:1.5b",
        configuration: LLMRegistry.qwen2_5_1_5b,
        type: .llm
    )
    static let smolLM_135M_4bit = ModelDefinition(
        name: "smolLM:135m",
        configuration: LLMRegistry.smolLM_135M_4bit,
        type: .llm
    )
    static let qwen3_0_6b_4bit = ModelDefinition(
        name: "qwen3:0.6b",
        configuration: LLMRegistry.qwen3_0_6b_4bit,
        type: .llm
    )
    static let qwen3_1_7b_4bit = ModelDefinition(
        name: "qwen3:1.7b",
        configuration: LLMRegistry.qwen3_1_7b_4bit,
        type: .llm
    )
    static let qwen3_4b_4bit = ModelDefinition(
        name: "qwen3:4b",
        configuration: LLMRegistry.qwen3_4b_4bit,
        type: .llm
    )
    static let qwen3_8b_4bit = ModelDefinition(
        name: "qwen3:8b",
        configuration: LLMRegistry.qwen3_8b_4bit,
        type: .llm
    )
    static let acereason_7b_4bit = ModelDefinition(
        name: "acereason:7B",
        configuration: LLMRegistry.acereason_7b_4bit,
        type: .llm
    )
    static let gemma3n_E2B_it_lm_4bit = ModelDefinition(
        name: "gemma3n:E2B",
        configuration: LLMRegistry.gemma3n_E2B_it_lm_4bit,
        type: .llm
    )
    static let gemma3n_E4B_it_lm_4bit = ModelDefinition(
        name: "gemma3n:E4B",
        configuration: LLMRegistry.gemma3n_E4B_it_lm_4bit,
        type: .llm
    )
}
