//
//  FeedViewAdapter.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/30/25.
//
import SwiftUI

struct FeedCellController: Identifiable {
    var id: String {
        model.id
    }
    private let selection: () -> Void
    private let model: ExercieseRecordViewModel
    public init(model: ExercieseRecordViewModel, selection: @escaping () -> Void) {
        self.model = model
        self.selection = selection
    }
    
    @ViewBuilder
    func cell() -> some View {
        FeedCell(model: model)
            .onTapGesture {
            selection()
        }
    }
}

final class FeedViewAdapter: ResourceView {
    private weak var feedPresenter: ContentViewModelPresenter?
    private let selection: (ExercieseRecord, Exercies?) -> Void
    private var exercieses: [String: Exercies] = [:]
    
    init(feedPresenter: ContentViewModelPresenter, selection: @escaping (ExercieseRecord, Exercies?) -> Void) {
        self.feedPresenter = feedPresenter
        self.selection = selection
    }
    
    func display(_ viewModel: [(ExercieseRecord, Exercies?)]) {
        guard let feedPresenter = feedPresenter else { return }
        
        let feed: [FeedCellController] = viewModel.map { record, exercies in
            let model = FeedPresenter.map(record, exerceise: exercies)
            return FeedCellController(model: model, selection:  { [selection] in
                selection(record, exercies)
            })
        }
        
        feedPresenter.display(feed)
    }
}
