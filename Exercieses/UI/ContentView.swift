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
    @Binding var navigationPath: NavigationPath
    
    init(
        navigationPath: Binding<NavigationPath>,
        feedPresenter: ContentViewModelPresenter,
        onRefresh: @escaping () -> Void,
        title: String) {
            self._navigationPath = navigationPath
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
            Group {
                List {
                    ForEach(viewModel.items) { controller in
                        controller.cell()
                    }
                }
                Text("Select an item")
                    .alert(item: $viewModel.error) { error in
                        Alert(
                            title: Text("Error"),
                            message: Text(error.message ?? ""),
                            dismissButton: .default(Text("OK"))
                        )
                    }
                    .navigationBarTitleDisplayMode(.inline)
                    .navigationTitle(title)
                    .onAppear {
                        viewModel.onAppear()
                    }
            }.refreshable {
                viewModel.pullToRefresh()
            }
        }
    }
}
