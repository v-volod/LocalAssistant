//
//  ModelDownloadingStatus.swift
//  LocalAssistant
//
//  Created by Volodymyr Voiko on 09.03.2026.
//

import Foundation
import LMKit

@MainActor
@Observable
final class ModelDownloadingStatus {
    var modelDownloadingProgress: [ModelDefinition.ID: Progress] = [ModelDefinition.default.id: Progress()]
}
