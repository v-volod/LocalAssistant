//
//  ConversationView.swift
//  LocalAssistant
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import SwiftUI
import LMKit

struct ConversationView: View {
    @Bindable var conversation: Conversation
    @Bindable var status: ModelDownloadingStatus

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                MessagesView(
                    messages: conversation.messages,
                    state: conversation.generationState
                )

                Divider()

                HStack {
                    TextField("Input", text: $conversation.input, prompt: Text("Enter your request"))

                    Button {
                        conversation.generate()
                    } label: {
                        Image(systemName: "paperplane.fill")
                    }
                    .keyboardShortcut(.defaultAction)
                }
                .padding()
            }
            .toolbar {
                Button(action: conversation.clear) {
                    Image(systemName: "paintbrush.fill")
                }

                Picker(
                    "Model",
                    selection: $conversation.conversationModel
                ) {
                    ForEach(conversation.availableModels, id: \.model.id) { conversationModel in
                        Text(conversationModel.model.name)
                            .tag(conversationModel)
                    }
                }
            }
        }
    }
}
