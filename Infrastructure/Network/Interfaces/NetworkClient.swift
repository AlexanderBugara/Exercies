//
//  NetworkClient.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import Foundation

enum API {
    case records
    case exersizeBy(String)
}
enum NetworkError: Error {
    case HTTPError
}

protocol NetworkClient {
    func load<T: Decodable>(_ api: API) async -> Result<T, NetworkError>
}
