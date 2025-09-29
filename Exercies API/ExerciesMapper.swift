//
//  ExerciesMapper.swift
//  ExerciesesTests
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import Foundation

public final class ExerciesMapper {
    private struct Root: Decodable {
        private let items: [Item]
        
        private struct Item: Decodable {
            let id: String
            let title: String
            let description: String
        }
        
        var exercieses: [Exercies] {
            return items.map {
                Exercies(
                    id: $0.id,
                    title: $0.title,
                    description: $0.description)
            }
        }
    }
    
    public enum Error: Swift.Error {
        case invalidData
    }
    
    public static func map(_ data: Data, from response: HTTPURLResponse) throws -> [Exercies] {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        
        guard isOK(response), let root = try? decoder.decode(Root.self, from: data) else {
            throw Error.invalidData
        }
        
        return root.exercieses
    }
    
    private static func isOK(_ response: HTTPURLResponse) -> Bool {
        (200...299).contains(response.statusCode)
    }
}
