//
//  ExercieseRecord.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import Foundation

public struct ExercieseRecord: Equatable, Hashable {
    let id: String
    let exerciseId: String
    let timestamp: Date
    let videoUrl: String
    let uploadMethod: String
    let status: String
}
