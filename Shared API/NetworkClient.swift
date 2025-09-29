//
//  NetworkClient.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import Foundation

protocol HTTPClient {
    typealias Result = Swift.Result<(Data, HTTPURLResponse), Error>
    func get(_ url: URL) async -> Result
}
