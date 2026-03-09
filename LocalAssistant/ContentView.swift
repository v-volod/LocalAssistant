//
//  ContentView.swift
//  LocalAssistant
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import SwiftUI
import LMKit
import Hub

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
        .task {
            let loader = DefaultModelContainerLoader() { definition, progress  in
                print("Loading \(definition.name): \(progress.localizedDescription ?? "???")")
            }
            do {
                _ = try await loader.load(.default)
            } catch {
                print("Loading failed with error: \(error)")
            }
        }
    }
}

#Preview {
    ContentView()
}
