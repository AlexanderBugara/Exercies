//
//  ExercieseRecordsMapperTests.swift
//  ExerciesesTests
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import XCTest
@testable import Exercieses

final class ExercieseRecordsMapperTests: XCTestCase {
    func test_map_throwsErrorOnNon2xxHTTPResponse() throws {
        let json = makeItemsJSON([])
        let samples = [199, 150, 300, 400, 500]
        
        try samples.forEach { code in
            XCTAssertThrowsError(
                try ExercieseRecordsMapper.map(json, from: HTTPURLResponse(statusCode: code))
            )
        }
    }
    
    func test_map_throwsErrorOn2xxHTTPResponseWithInvalidJSON() throws {
        let invalidJSON = Data("invalid json".utf8)
        let samples = [200, 201, 250, 280, 299]
        
        try samples.forEach { code in
            XCTAssertThrowsError(
                try ExercieseRecordsMapper.map(invalidJSON, from: HTTPURLResponse(statusCode: code))
            )
        }
    }
    
    func test_map_deliversNoItemsOn2xxHTTPResponseWithEmptyJSONList() throws {
        let emptyListJSON = makeItemsJSON([])
        let samples = [200, 201, 250, 280, 299]
        
        try samples.forEach { code in
            let result = try ExercieseRecordsMapper.map(emptyListJSON, from: HTTPURLResponse(statusCode: code))
            
            XCTAssertEqual(result, [])
        }
    }
    
    func test_map_deliversItemsOn2xxHTTPResponseWithJSONItems() throws {
        let item1 = makeItem(
            id: "rec1",
            exerciseId: "ex1",
            timestamp: (Date(timeIntervalSince1970: 1753193400), "2025-07-22T14:10:00Z"),
            videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4",
            uploadMethod: "WIFI",
            status: "SCORED"
        )
       
        let item2 = makeItem(
            id: "rec2",
            exerciseId: "ex2",
            timestamp: (Date(timeIntervalSince1970: 1752840000), "2025-07-18T12:00:00Z"),
            videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
            uploadMethod: "CELLULAR",
            status: "PENDING"
        )
        let item3 = makeItem(
            id: "rec3",
            exerciseId: "ex1",
            timestamp: (Date(timeIntervalSince1970: 1752840000), "2025-07-18T12:00:00Z"),
            videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4",
            uploadMethod: "WIFI",
            status: "REJECTED"
        )
        
        let json = makeItemsJSON([item1.json, item2.json, item3.json])
        let samples = [200, 201, 250, 280, 299]
        
        try samples.forEach { code in
            let result = try ExercieseRecordsMapper.map(json, from: HTTPURLResponse(statusCode: code))
            
            XCTAssertEqual(result, [item1.model, item2.model, item3.model])
        }
    }
    
    // MARK: - Helpers

    private func makeItem(id: String, exerciseId: String, timestamp: (date: Date, iso8601String: String), videoUrl: String, uploadMethod: String, status: String) -> (model: ExercieseRecord, json: [String: Any]) {
        let item = ExercieseRecord(id: id, exerciseId: exerciseId, timestamp: timestamp.date, videoUrl: videoUrl, uploadMethod: uploadMethod, status: status)
        
        let json: [String: Any] = [
            "id": id,
            "exerciseId":exerciseId,
            "timestamp": timestamp.iso8601String,
            "videoUrl": videoUrl,
            "uploadMethod": uploadMethod,
            "status": status
        ]
        
        return (item, json)
    }
}
