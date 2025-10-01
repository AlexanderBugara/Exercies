//
//  ContentViewModel.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/30/25.
//

import Foundation

final class ContentViewModel: ObservableObject {
    @Published var items: [FeedCellController]
    @Published var error: ResourceErrorViewModel?
    @Published var isLoading: Bool = false
    
    private var onRefresh: (() -> Void)?
    private var onPullToRefresh: (() -> Void)?
    
    init(
        feedPresenter: ContentViewModelPresenter,
        items: [FeedCellController],
        onRefresh: @escaping () -> Void) {
            self.items = items
            self.onRefresh = onRefresh
            self.onPullToRefresh = onRefresh
            feedPresenter.delegate = self
        }
    
    func onAppear() {
        onRefresh?()
    }
    
    func pullToRefresh() {
        onPullToRefresh?()
    }
    
    func display(_ viewModel: [FeedCellController]) {
        onRefresh = nil
        items = viewModel
    }
    
    func display(_ viewModel: ResourceErrorViewModel) {
        error = viewModel.message == nil ? nil : viewModel
        if viewModel.message != nil {
            onRefresh = nil
        }
    }
    
    func display(_ viewModel: ResourceLoadingViewModel) {
        isLoading = viewModel.isLoading
    }
}
