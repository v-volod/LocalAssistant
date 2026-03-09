//
//  MessagesView.swift
//  LocalAssistant
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import SwiftUI
import LMKit

struct MessagesView: View {
    let messages: [Message]
    let state: GenerationState?

    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(messages) { message in
                    MessageView(message: message)
                        .padding(.horizontal, 16)
                }
                if state == .thinking {
                    ProgressView()
                }
            }
            .padding(.vertical, 8)
        }
        .defaultScrollAnchor(.bottom, for: .sizeChanges)
    }
}

#Preview {
    MessagesView(messages: [
        .prompt(Prompt(id: .init(), content: .init(text: "Hello assistant!"), date: .now)),
        .response(ModelResponse(id: .init(), text: "Hello user!", date: .now))
    ], state: .thinking)
}
