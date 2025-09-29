//
//  URLSessionHTTPClient.swift
//  Exercieses
//
//  Created by bl on 29.09.25.
//
import Foundation

final class URLSessionHTTPClient: HTTPClient {
    func get(_ url: URL) async -> HTTPClient.Result {
        do {
            let (data, response) = try await session.data(from: url)
            if let response = response as? HTTPURLResponse {
                return .success((data, response))
            } else {
                throw UnexpectedValuesRepresentation()
            }
        } catch {
            return .failure(error)
        }
    }
    
    private let session: URLSession
    
    public init(session: URLSession) {
        self.session = session
    }
    
    private struct UnexpectedValuesRepresentation: Error {}

}
