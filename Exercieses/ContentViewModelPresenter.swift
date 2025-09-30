//
//  ContentViewModelPresenter.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/30/25.
//

import Foundation

final class ContentViewModelPresenter: ResourceErrorView, ResourceLoadingView, ResourceView {
    typealias ResourceViewModel = [FeedCellController]
    weak var delegate: ContentViewModel?
    
    func display(_ viewModel: [FeedCellController]) {
        Task { @MainActor in
            delegate?.display(viewModel)
        }
    }
    
    func display(_ viewModel: ResourceErrorViewModel) {
        Task { @MainActor in
            delegate?.display(viewModel)
        }
    }
    
    func display(_ viewModel: ResourceLoadingViewModel) {
        Task { @MainActor in
            delegate?.display(viewModel)
        }
    }
}
