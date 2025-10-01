//
//  FeedUIComposer.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/30/25.
//

import SwiftUI

public final class FeedUIComposer {
    private init() {}
    private typealias FeedPresentationAdapter = LoadResourcePresentationAdapter<[(ExercieseRecord, Exercies?)], FeedViewAdapter>
    public static func feedComposedWith(
        navigationPath: Binding<NavigationPath>,
        loader: @escaping () async -> Result<[(ExercieseRecord, Exercies?)], Error>,
        selection: @escaping (ExercieseRecord, Exercies?) -> Void) -> ContentView {
        setupNetworkStub()
        let adaper = FeedPresentationAdapter(load: loader)
        let feedPresenter = ContentViewModelPresenter()
        adaper.presenter = LoadResourcePresenter(
            resourceView: FeedViewAdapter(
                feedPresenter: feedPresenter,
                selection: selection),
            loadingView: WeakRefVirtualProxy(feedPresenter),
            errorView: WeakRefVirtualProxy(feedPresenter))
        return ContentView(
            navigationPath: navigationPath,
            feedPresenter: feedPresenter,
            onRefresh: adaper.loadResource,
            title: ExercieseRecordsPresenter.title)
    }
    
    private static func setupNetworkStub() {
        URLProtocolStub.removeAllStubs()
        let url = URL(string: "https://google.com")!
       
        if let path = Bundle.main.url(forResource: "exerciese_records", withExtension: "json") {
            do {
                let data = try Data(contentsOf: path)
                URLProtocolStub.stub(
                    for: url,
                    data: data,
                    response: HTTPURLResponse(
                        url: url,
                        statusCode: 200,
                        httpVersion: nil,
                        headerFields: nil
                    )!,
                    error: nil,
                    delay: 1)
            } catch {
                print("Error reading JSON file:", error)
            }
        }
    }
}
