//
//  URLSessionHTTPClientTests.swift
//  URLSessionHTTPClientTests
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import XCTest
@testable import Exercieses

final class URLSessionHTTPClientTests: XCTestCase {
    override func tearDown() {
        super.tearDown()
        
        URLProtocolStub.removeAllStubs()
    }
    func test_getFromURL_deliversDataAndResponse() async throws {
        let sut = makeSUT()
        let url = URL(string: "https://example.com")!
        let expectedData = Data("test".utf8)
        let expectedResponse = HTTPURLResponse(
            url: url,
            statusCode: 200,
            httpVersion: nil,
            headerFields: nil
        )!

        URLProtocolStub.stub(for: URL(string: "https://example.com")!, data: expectedData, response: expectedResponse, error: nil)

        let result = await sut.get(url)
        switch result {
        case let .success((data, response)):
            XCTAssertEqual(String(data: data, encoding: .utf8), "test")
            XCTAssertEqual(response.statusCode, 200)
        default: XCTFail()
        }
//        XCTAssertEqual(data, expectedData)
//        XCTAssertEqual(response.statusCode, 200)
    }
//        HTTPClientMock(bundle: Bundle.init(for: BundleHelper.self))
//        let result: Result<[RemoteExRecord], NetworkError> = await client.load(.records)
//        let records = try result.get()
//        XCTAssertEqual(records, RemoteExRecord.makeMock())
//    }
//    
//    func test_load_exercies_by_id_ReturnExercies() async throws {
//        let client = HTTPClientMock(bundle: Bundle.init(for: BundleHelper.self))
//        let result: Result<[RemoteExercies], NetworkError> = await client.load(.exersizeBy(""))
//        let exersieses = try result.get()
//        XCTAssertEqual(exersieses, RemoteExercies.makeMock())
//    }
    
    private func makeSUT(file: StaticString = #filePath, line: UInt = #line) -> HTTPClient {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [URLProtocolStub.self]
        let session = URLSession(configuration: configuration)
        return URLSessionHTTPClient(session: session)
    }
    
    func anyURL() -> URL {
        return URL(string: "http://any-url.com")!
    }
}


private extension RemoteExercies {
    static func makeMock() -> [RemoteExercies] {
        [
            RemoteExercies(
                id: "ex1",
                title: "Shooting Drill",
                description: "Practice your shooting accuracy from different angles and distances using cones and targets."),
            RemoteExercies(
                id: "ex2",
                title: "Cone Sprint Test",
                description: "Sprint between cones in various formations to improve speed and agility. Watch your form!"),
        ]
    }
}
