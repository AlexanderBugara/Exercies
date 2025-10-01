//
//  DetailView.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/30/25.
//

import SwiftUI

public struct DetailModel {
    let title: String
    let description: String
    let uploadMethod: String
    let status: String
    let videoURL: URL
}

public struct DetailView: View {
    let model: DetailModel
    
    public var body: some View {
        Group {
            Text(model.description)
            Text(model.uploadMethod)
            Text(model.status)
            Text(model.videoURL.absoluteString)
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle(model.title)
    }
}

