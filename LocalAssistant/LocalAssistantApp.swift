//
//  LocalAssistantApp.swift
//  LocalAssistant
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import SwiftUI
import LMKit

@main
struct LocalAssistantApp: App {
    let modelDownloadingStatus: ModelDownloadingStatus
    let session: ModelSession

    init() {
        let status = ModelDownloadingStatus()
        let loader = CachingModelContainerLoader(
            loader: DefaultModelContainerLoader(progressHandler: { model, progress in
                Task { @MainActor in
                    status.modelDownloadingProgress[model.id] = progress
                }
            })
        )
        self.modelDownloadingStatus = status
        self.session = ConversationModelSession(loader: loader)
    }

    var body: some Scene {
        WindowGroup {
            ConversationView(
                conversation: Conversation(session: session),
                status: modelDownloadingStatus
            )
        }
    }
}
