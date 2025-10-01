//
//  NetworkStub.swift
//  ExerciesesTests
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import Foundation

class URLProtocolStub: URLProtocol {
    private struct Stub {
        let handler: (URLProtocolStub) -> Void
        let delay: TimeInterval
    }
    
    private static var stubs: [URL: Stub] = [:]
    private static let queue = DispatchQueue(label: "URLProtocolStub.queue")

    // MARK: - Public API
    
    static func stub(
        for url: URL,
        data: Data? = nil,
        response: URLResponse? = nil,
        error: Error? = nil,
        delay: TimeInterval
    ) {
        let stub = Stub(
            handler: { urlProtocol in
                guard let client = urlProtocol.client else { return }
                
                if let response {
                    client.urlProtocol(urlProtocol, didReceive: response, cacheStoragePolicy: .notAllowed)
                }
                if let data {
                    client.urlProtocol(urlProtocol, didLoad: data)
                }
                if let error {
                    client.urlProtocol(urlProtocol, didFailWithError: error)
                } else {
                    client.urlProtocolDidFinishLoading(urlProtocol)
                }
            },
            delay: delay
        )
        queue.sync {
            stubs[url] = stub
        }
    }
    
    static func removeAllStubs() {
        queue.sync { stubs.removeAll() }
    }
    
    // MARK: - URLProtocol overrides
    
    override class func canInit(with request: URLRequest) -> Bool { true }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }
    
    override func startLoading() {
        guard let client = client else { return }
        guard let url = request.url else {
            client.urlProtocol(self, didFailWithError: URLError(.badURL))
            return
        }

        let stub = URLProtocolStub.queue.sync {
            URLProtocolStub.stubs[url]
        }

        if let stub = stub {
            DispatchQueue.global().asyncAfter(deadline: .now() + stub.delay) {
                stub.handler(self)
            }
        } else {
            let error = NSError(
                domain: "URLProtocolStubError",
                code: -1,
                userInfo: [NSLocalizedDescriptionKey: "No stub registered for \(url.absoluteString)"]
            )
            client.urlProtocol(self, didFailWithError: error)
        }
    }
    
    override func stopLoading() {}
}

