//
//  Message.swift
//  LMKit
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import Foundation

public enum Message: Sendable {
    case prompt(Prompt)
    case response(ModelResponse)
}

extension Message: Identifiable {
    public var id: UUID {
        switch self {
        case .prompt(let prompt):
            prompt.id
        case .response(let modelResponse):
            modelResponse.id
        }
    }
}
