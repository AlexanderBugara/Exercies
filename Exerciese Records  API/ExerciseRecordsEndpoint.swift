//
//  ExerciseRecordsEndpoint.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 10/1/25.
//

import Foundation

public enum ExerciseRecordsEndpoint {
    case list
    
    public func url(baseURL: URL) -> URL {
        switch self {
        case .list:
            return baseURL.appendingPathComponent("/v1/exerceieses")
        }
    }
}
