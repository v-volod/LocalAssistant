//
//  ModelType.swift
//  LMKit
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import MLXLLM
import MLXLMCommon

public enum ModelType: Sendable {
    case llm
}

extension ModelType {
    var factory: ModelFactory {
        switch self {
        case .llm: LLMModelFactory.shared
        }
    }
}
