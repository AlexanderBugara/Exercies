//
//  RemoteExRecord.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import Foundation

struct RemoteExRecord: Decodable, Equatable {
    let id: String
    let exerciseId: String
    let timestamp: String
    let videoUrl: String
    let uploadMethod: String
    let status: String
}
