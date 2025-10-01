//
//  ExercieseRecordsMapper.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import Foundation
public final class ExercieseRecordsMapper {
    private struct Item: Decodable {
        let id: String
        let exerciseId: String
        let timestamp: Date
        let videoUrl: String
        let uploadMethod: String
        let status: String
    }
    
    public enum Error: Swift.Error {
        case invalidData
    }
    
    public static func map(_ data: Data, from response: HTTPURLResponse) throws -> [ExercieseRecord] {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        
        guard isOK(response), let items = try? decoder.decode([Item].self, from: data) else {
            throw Error.invalidData
        }

        return items.map {
            ExercieseRecord(
                id: $0.id,
                exerciseId: $0.exerciseId,
                timestamp: $0.timestamp,
                videoUrl: $0.videoUrl,
                uploadMethod: $0.uploadMethod,
                status: $0.status)
        }
    }
    
    private static func isOK(_ response: HTTPURLResponse) -> Bool {
        (200...299).contains(response.statusCode)
    }
}
