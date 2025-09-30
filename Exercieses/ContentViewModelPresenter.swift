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
        delegate?.display(viewModel)
    }
    
    func display(_ viewModel: ResourceErrorViewModel) {
        delegate?.display(viewModel)
    }
    
    func display(_ viewModel: ResourceLoadingViewModel) {
        delegate?.display(viewModel)
    }
}
