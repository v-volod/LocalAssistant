//
//  ResponseView.swift
//  LocalAssistant
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import SwiftUI
import LMKit

struct ResponseView: View {
    private static let placeholder = String(Array(repeating: "a", count: 100))

    let text: String
    let date: Date

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(text.isEmpty ? Self.placeholder : text)
                    .redacted(reason: text.isEmpty ? .placeholder : [])
                    .font(.body)
                    .foregroundStyle(.primary)
                    .textSelection(.enabled)
                Text(date, format: .dateTime)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
    }
}

#Preview {
    ResponseView(text: "Hello world!", date: .now)
}
