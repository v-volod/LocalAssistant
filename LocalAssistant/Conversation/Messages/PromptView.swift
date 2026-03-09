//
//  PromptView.swift
//  LocalAssistant
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import SwiftUI
import LMKit

struct PromptView: View {
    let text: String
    let date: Date

    var body: some View {
        HStack {
            Spacer()
            VStack(alignment: .leading) {
                Text(text)
                    .font(.body)
                    .foregroundStyle(.primary)
                    .textSelection(.enabled)
                Text(date, format: .dateTime)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(8)
            .background(.tint, in: .rect(cornerRadius: 16))
        }
    }
}

#Preview {
    PromptView(text: "Hello world!", date: .now)
}
