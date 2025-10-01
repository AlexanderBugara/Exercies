//
//  FeedLoader.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 10/1/25.
//

import Foundation

public protocol FeedLoader {
    func loadFeed(from url: URL) async throws -> [(ExercieseRecord, Exercies?)]
}
