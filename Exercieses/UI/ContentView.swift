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
                if viewModel.items.isEmpty {
                    EmptyExView()
                } else {
                    ContentList(items: viewModel.items)
                }
            }
            .onAppear {
                viewModel.onAppear()
            }.refreshable {
                viewModel.pullToRefresh()
            }
            .alert(item: $viewModel.error) { error in
                Alert(
                    title: Text("Error"),
                    message: Text(error.message ?? ""),
                    dismissButton: .default(Text("OK"))
                )
            }
            .navigationBarTitleDisplayMode(.inline)
            .navigationTitle(title)
            
            
        }
    }
}

struct ContentList: View {
    let items: [FeedCellController]
    var body: some View {
        Group {
            List {
                ForEach(items) { controller in
                    controller.cell()
                }
            }
            Text("Select an item")
        }
    }
}
struct EmptyExView: View {
    
    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                Image(systemName: "tray")
                    .font(.system(size: 48))
                    .foregroundColor(.gray)
                
                Text("No items available")
                    .font(.headline)
                    .foregroundColor(.secondary)
                
                Text("Pull down to refresh")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity, minHeight: 300)
        }
    }
}
