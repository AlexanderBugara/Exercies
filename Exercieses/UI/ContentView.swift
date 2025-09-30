//
//  ContentView.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import SwiftUI

public struct ContentView: View {
    @StateObject private var viewModel: ContentViewModel
    private let onRefresh: () -> Void
    private let title: String
    
    init(
        feedPresenter: ContentViewModelPresenter,
        onRefresh: @escaping () -> Void,
        title: String) {
            self.onRefresh = onRefresh
            self.title = title
            self._viewModel = StateObject(
                wrappedValue: ContentViewModel(
                feedPresenter: feedPresenter,
                items: [],
                onRefresh: onRefresh)
            )
        }
    
    public var body: some View {
        if viewModel.isLoading {
            LoadingView()
        } else {
            NavigationView {
                List {
                    ForEach(viewModel.items) { controller in
                        NavigationLink(destination: DetailView()) {
                            controller.cell()
                        }
                    }
                }
                Text("Select an item")
            }
            .alert(item: $viewModel.error) { error in
                Alert(
                    title: Text("Error"),
                    message: Text(error.message ?? ""),
                    dismissButton: .default(Text("OK"))
                )
            }
            .navigationTitle(title)
            .onAppear {
                viewModel.onAppear()
            }
        }
    }
}
