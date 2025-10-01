//
//  ExerciseRecordsEndpoint.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 10/1/25.
//

import Foundation

public enum ExerciseEndpoint {
    case exerciese(String)
    
    public func url(baseURL: URL) -> URL {
        switch self {
        case let .exerciese(id):
            return baseURL.appendingPathComponent("/v1/exerciese=\(id)")
        }
    }
}
