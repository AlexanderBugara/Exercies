//
//  HTTPClientMock.swift
//  Exercieses
//
//  Created by bl on 29.09.25.
//

import Foundation

final class HTTPClientMock: NetworkClient {
    private let bundle: Bundle
    init(bundle: Bundle = .main) {
        self.bundle = bundle
    }
    
    func load<T: Decodable>(_ api: API) async -> Result<T, NetworkError> {
        guard let path = api.path(), let url = bundle.url(forResource: path, withExtension: "json") else {
            return .failure(.HTTPError)
        }
        
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let decoded = try decoder.decode(T.self, from: data)
            return .success(decoded)
        } catch {
            return .failure(.HTTPError)
        }
    }
}

private extension API {
    func path() -> String? {
        switch self {
        case .records: return "exerciese_records"
        case .exersizeBy: return "exercieses"
        }
    }
}

