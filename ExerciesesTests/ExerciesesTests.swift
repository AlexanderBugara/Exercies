//
//  ExerciesesTests.swift
//  ExerciesesTests
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import XCTest
@testable import Exercieses

final class NetworkTests: XCTestCase {
    func test_load_records_ReturnRemoteRecordsErray() throws {
        let client = HTTPClientMock(bundle: Bundle.init(for: BundleHelper.self))
        let result: Result<[RemoteExRecord], NetworkError> = client.load(.records)
        let records = try result.get()
        XCTAssertEqual(records, RemoteExRecord.makeMock())
    }
    
}

private extension RemoteExRecord {
    static func makeMock() -> [RemoteExRecord] {
        [
            RemoteExRecord(
                id: "rec1",
                exerciseId: "ex1",
                timestamp: "2025-07-22T14:10:00Z",
                videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4",
                uploadMethod: "WIFI",
                status: "SCORED"),
            RemoteExRecord(
                id: "rec2",
                exerciseId: "ex2",
                timestamp: "2025-07-20T09:30:00Z",
                videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
                uploadMethod: "CELLULAR",
                status: "PENDING"),
            RemoteExRecord(
                id: "rec3",
                exerciseId: "ex1",
                timestamp: "2025-07-18T12:00:00Z",
                videoUrl: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4",
                uploadMethod: "WIFI",
                status: "REJECTED")
        ]
    }
}
