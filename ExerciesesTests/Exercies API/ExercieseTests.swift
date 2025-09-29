//
//  ExercieseRecordsMapperTests.swift
//  ExerciesesTests
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import XCTest
@testable import Exercieses

final class ExercieseTests: XCTestCase {
    func test_map_throwsErrorOnNon2xxHTTPResponse() throws {
        let json = makeItemsJSON([])
        let samples = [199, 150, 300, 400, 500]
        
        try samples.forEach { code in
            XCTAssertThrowsError(
                try ExerciesMapper.map(json, from: HTTPURLResponse(statusCode: code))
            )
        }
    }
    
    func test_map_throwsErrorOn2xxHTTPResponseWithInvalidJSON() throws {
        let invalidJSON = Data("invalid json".utf8)
        let samples = [200, 201, 250, 280, 299]
        
        try samples.forEach { code in
            XCTAssertThrowsError(
                try ExerciesMapper.map(invalidJSON, from: HTTPURLResponse(statusCode: code))
            )
        }
    }
    
    func test_map_deliversNoItemsOn2xxHTTPResponseWithEmptyJSONList() throws {
        let emptyListJSON = makeItemsJSON([])
        let samples = [200, 201, 250, 280, 299]
        
        try samples.forEach { code in
            let result = try ExerciesMapper.map(emptyListJSON, from: HTTPURLResponse(statusCode: code))
            
            XCTAssertEqual(result, [])
        }
    }
    
    func test_map_deliversItemsOn2xxHTTPResponseWithJSONItems() throws {
        let item1 = makeItem(id: "ex1", title: "Shooting Drill", description: "Practice your shooting accuracy from different angles and distances using cones and targets.")
        let item2 = makeItem(id: "ex2", title: "Cone Sprint Test", description: "Sprint between cones in various formations to improve speed and agility. Watch your form!")
        
        let samples = [200, 201, 250, 280, 299]
        
        let json = makeItemsJSON([item1.json, item2.json])
        try samples.forEach { code in
            let result = try ExerciesMapper.map(json, from: HTTPURLResponse(statusCode: code))
            XCTAssertEqual(result, [item1.model, item2.model])
        }
    }
    
    // MARK: - Helpers

    private func makeItem(id: String, title: String, description: String) -> (model: Exercies, json: [String: Any]) {
        
        let item = Exercies(
            id: id, 
            title: title, 
            description: description
        )
        
        let json: [String: Any] = [
            "id": id,
            "title": title,
            "description": description
        ]
        
        return (item, json)
    }
}
