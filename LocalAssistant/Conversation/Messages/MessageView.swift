//
//  MessageView.swift
//  LocalAssistant
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import SwiftUI
import LMKit

struct MessageView: View {
    let message: Message

    var body: some View {
        switch message {
        case .prompt(let prompt):
            PromptView(
                text: prompt.content.text,
                date: prompt.date
            )
        case .response(let modelResponse):
            ResponseView(
                text: modelResponse.text,
                date: modelResponse.date
            )
        }
    }
}
