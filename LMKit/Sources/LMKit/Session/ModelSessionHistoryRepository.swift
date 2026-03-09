//
//  ModelSessionHistoryRepository.swift
//  LMKit
//
//  Created by Volodymyr Voiko on 09.03.2026.
//


public protocol ModelSessionHistoryRepository: Sendable {
    func load() async -> ModelSessionHistory
}
