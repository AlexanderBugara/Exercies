//
//  ContentView.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import SwiftUI
import CoreData

final class ContentViewModel: ObservableObject {
    @Published var items: [FeedCellController]
    @Published var isError: Bool = false
    @Published var isLoading: Bool = false
    var error: ResourceErrorViewModel?
    
    private let onRefresh: () -> Void
    
    init(
        feedPresenter: ContentViewModelPresenter,
        items: [FeedCellController],
        onRefresh: @escaping () -> Void) {
        self.items = items
        self.onRefresh = onRefresh
        feedPresenter.delegate = self
    }
    
    func onAppear() {
        onRefresh()
    }
    
    func display(_ viewModel: [FeedCellController]) {
        items = viewModel
    }
    
    func display(_ viewModel: ResourceErrorViewModel) {
        error = viewModel
        isError = true
    }
    
    func display(_ viewModel: ResourceLoadingViewModel) {
        isLoading = viewModel.isLoading
    }
}

struct FeedCell: View {
    var body: some View {
        VStack(alignment: .leading) {
            Text("Title")
                .font(.headline)
            Text("Subtitle")
                .font(.subheadline)
                .foregroundColor(.gray)
            Text("Subtitle")
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        Spacer()
        Image(systemName: "chevron.right")
            .foregroundColor(.gray)
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(8)
    }
}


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
        NavigationView {
            List {
                ForEach(viewModel.items) { item in
                    NavigationLink(destination: DetailView()) {
                        FeedCell()
                    }
                }
            }
            Text("Select an item")
        }
        .navigationTitle(title)
        .onAppear {
            viewModel.onAppear()
        }
        
    }
}

private let itemFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .short
    formatter.timeStyle = .medium
    return formatter
}()
