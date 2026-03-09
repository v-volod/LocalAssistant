//
//  CachingModelContainerLoader.swift
//  LMKit
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import MLXLMCommon
import Foundation

public actor CachingModelContainerLoader: ModelContainerLoader {
    private let cache = NSCache<NSString, ModelContainer>()
    private var tasks = [ModelDefinition.ID: Task<ModelContainer, Error>]()

    private let loader: ModelContainerLoader

    public init(loader: ModelContainerLoader) {
        self.loader = loader
    }
    
    public func load(_ definition: ModelDefinition) async throws -> ModelContainer {
        if let container = cache.object(forKey: definition.id as NSString) {
            return container
        }
        if let tasks = tasks[definition.id] {
            return try await tasks.value
        }
        let containerTask = Task<ModelContainer, Error> {
            let container = try await loader.load(definition)
            cache.setObject(container, forKey: definition.id as NSString)
            return container
        }
        tasks[definition.id] = containerTask
        return try await containerTask.value
    }
}
