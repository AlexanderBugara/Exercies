//
//  SharedHelper.swift
//  ExerciesesTests
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import Foundation

func makeItemsJSON(_ items: [[String: Any]]) -> Data {
    let json = ["items": items]
    return try! JSONSerialization.data(withJSONObject: json)
}

func makeItemJSON(_ item: [String: Any]) -> Data {
    return try! JSONSerialization.data(withJSONObject: item)
}

extension HTTPURLResponse {
    convenience init(statusCode: Int) {
        self.init(url: anyURL(), statusCode: statusCode, httpVersion: nil, headerFields: nil)!
    }
}
func anyURL() -> URL {
    return URL(string: "http://any-url.com")!
}
