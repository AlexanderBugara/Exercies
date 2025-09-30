//
//  LoadResourcePresentationAdapter.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/30/25.
//

import Foundation

protocol Loading {
    func load() -> Result<Void, Error>
}
final class LoadResourcePresentationAdapter<Resource, View: ResourceView> {
    private let load: () async -> Result<Resource, Error>
    private var isLoading = false
    
    var presenter: LoadResourcePresenter<Resource, View>?
    
    init(load: @escaping () async -> Result<Resource, Error>) {
        self.load = load
    }
    
    func loadResource() {
        Task {
            guard !isLoading else { return }
            presenter?.didStartLoading()
            isLoading = true
            let result = await load()
            switch result {
            case let .success(resource):
                isLoading = false
                presenter?.didFinishLoading(with: resource)
            case let .failure(error):
                isLoading = false
                presenter?.didFinishLoading(with: error)
            }
        }
    }
}
