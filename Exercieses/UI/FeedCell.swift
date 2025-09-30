//
//  FeedCell.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/30/25.
//

import SwiftUI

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
