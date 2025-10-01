//
//  FeedCell.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/30/25.
//

import SwiftUI

struct FeedCell: View {
    private let model: ExercieseRecordViewModel
    init(model: ExercieseRecordViewModel) {
        self.model = model
    }
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(model.exerciesTitle)
                    .font(.headline)
                Text(model.timestamp)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                Text(model.status)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            Spacer()
            Image(systemName: "chevron.right")
            .foregroundColor(.gray)
        }.contentShape(Rectangle())
    }
}
