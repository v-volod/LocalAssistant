//
//  DefaultModelContainerLoader.swift
//  LMKit
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import Foundation
import MLX
import MLXLMCommon
import Hub

public final class DefaultModelContainerLoader: ModelContainerLoader {
    private static let memoryCacheLimit = 20 * 1024 * 1024

    private let downloadBase: URL?
    private let progressHandler: @Sendable (ModelDefinition, Progress) -> Void

    public init(
        downloadBase: URL? = URL.downloadsDirectory,
        progressHandler: @escaping @Sendable (ModelDefinition, Progress) -> Void = { _, _ in }
    ) {
        self.downloadBase = downloadBase
        self.progressHandler = progressHandler
    }

    public func load(_ definition: ModelDefinition) async throws -> ModelContainer {
        Memory.cacheLimit = Self.memoryCacheLimit
        return try await definition.type.factory.loadContainer(
            hub: .init(downloadBase: downloadBase),
            configuration: definition.configuration
        ) { [progressHandler] progress in
            progressHandler(definition, progress)
        }
    }
}
