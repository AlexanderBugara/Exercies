//
//  ExerciesMapper.swift
//  ExerciesesTests
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import Foundation

public final class ExerciesMapper {
    private struct Item: Decodable, Encodable {
        let id: String
        let title: String
        let description: String
    }
    
    public enum Error: Swift.Error {
        case invalidData
    }
    
    public static func map(_ data: Data, from response: HTTPURLResponse) throws -> [Exercies] {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        
        guard isOK(response), let items = try? decoder.decode([Item].self, from: data) else {
            throw Error.invalidData
        }
        
        return items.map {
            Exercies(
                id: $0.id,
                title: $0.title,
                description: $0.description)
        }
    }
    
    public static func data(_ exercieses: [Exercies], from response: HTTPURLResponse) throws -> Data {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        
        guard isOK(response), let data = try? encoder.encode(exercieses.map {
            Item(id: $0.id,
                 title: $0.title,
                 description: $0.description)
        }.self) else {
            throw Error.invalidData
        }
        
        return data
    }
    
    private static func isOK(_ response: HTTPURLResponse) -> Bool {
        (200...299).contains(response.statusCode)
    }
}
