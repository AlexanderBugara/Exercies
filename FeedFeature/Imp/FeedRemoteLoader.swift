//
//  FeedRemoteLoader.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 10/1/25.
//

import Foundation

actor ExercisesCache {
    private var cache: [String: Exercies] = [:]
    
    func get(for id: String) -> Exercies? {
        cache[id]
    }
    
    func set(_ exercise: Exercies, for id: String) {
        cache[id] = exercise
    }
}

struct FeedRemoteLoader: FeedLoader {
    private let client: HTTPClient
    private let cache = ExercisesCache()
    private let baseURL: () -> URL
    init(client: HTTPClient, baseURL: @escaping () -> URL) {
        self.client = client
        self.baseURL = baseURL
    }
    
    func loadFeed(from url: URL) async throws -> [(ExercieseRecord, Exercies?)] {
        let result = await client.get(url)
        switch result {
        case let .success(response): 
            let records = try ExercieseRecordsMapper.map(response.0, from: response.1)
            return try await loadExercises(records)
        case let .failure(error): 
            throw error
        }
    }
    
    private func loadExercises(_ records: [ExercieseRecord]) async throws -> [(ExercieseRecord, Exercies?)] {
        try await withThrowingTaskGroup(of: (ExercieseRecord, Exercies?).self) { group in
            for record in records {
                group.addTask {
                    if let cached = await cache.get(for: record.id) {
                        return (record, cached)
                    }
                    let url = ExerciseEndpoint.exerciese(record.exerciseId).url(baseURL: baseURL())
                    let result = await client.get(url)
                    
                    switch result {
                    case let .success((data, response)):
                        let exercises = try ExerciesMapper.map(data, from: response)
                        guard let exercise = exercises.first else {
                            return (record, nil)
                        }
                        await cache.set(exercise, for: record.id)
                        return (record, exercise)
                    case .failure:
                        return (record, nil)
                    }
                }
            }
            
            var result: [(ExercieseRecord, Exercies?)] = []
            for try await pair in group {
                result.append(pair)
            }
            return result
        }
    }
}
