//
//  FeedUIComposer.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/30/25.
//

import SwiftUI

public final class FeedUIComposer {
    private init() {}
    private typealias FeedPresentationAdapter = LoadResourcePresentationAdapter<[(ExercieseRecord, Exercies)], FeedViewAdapter>
    public static func feedComposedWith(loader: @escaping () async -> Result<[(ExercieseRecord, Exercies)], Error>, selection: @escaping (ExercieseRecordViewModel) -> Void) -> ContentView {
        let adaper = FeedPresentationAdapter(load: loader)
        let feedPresenter = ContentViewModelPresenter()
        adaper.presenter = LoadResourcePresenter(
            resourceView: FeedViewAdapter(
                feedPresenter: feedPresenter,
                selection: selection),
            loadingView: WeakRefVirtualProxy(feedPresenter),
            errorView: WeakRefVirtualProxy(feedPresenter))
        return ContentView(
            feedPresenter: feedPresenter,
            onRefresh: adaper.loadResource,
            title: ExercieseRecordsPresenter.title)
    }
}
