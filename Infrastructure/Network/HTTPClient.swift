//
//  HTTPClient.swift
//  Exercieses
//
//  Created by bl on 29.09.25.
//
import Foundation

final class HTTPClient: NetworkClient {
    let client = URLSession.shared
    func load<T>(_ api: API) -> Result<T, NetworkError> where T : Decodable {
        .failure(.HTTPError)
    }
}
