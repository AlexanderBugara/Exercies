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
        ScrollView {
            VStack(spacing: 20) {
                Text(model.title)
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .padding(.top, 16)
                
                VStack(alignment: .leading, spacing: 8) {
                    Label("Description", systemImage: "text.justify")
                        .font(.headline)
                    Text(model.description)
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .shadow(radius: 1)
                
                VStack(alignment: .leading, spacing: 8) {
                    Label("Upload Method", systemImage: "arrow.up.doc")
                        .font(.headline)
                    Text(model.uploadMethod)
                        .font(.body)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .shadow(radius: 1)
                
                VStack(alignment: .leading, spacing: 8) {
                    Label("Status", systemImage: "checkmark.seal")
                        .font(.headline)
                    Text(model.status)
                        .font(.body)
                        .foregroundColor(model.status.lowercased() == "completed" ? .green : .orange)
                        .fontWeight(.semibold)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .shadow(radius: 1)
                
                VStack(alignment: .leading, spacing: 8) {
                    Label("Video URL", systemImage: "video")
                        .font(.headline)
                    Link(destination: model.videoURL) {
                        Text(model.videoURL.absoluteString)
                            .font(.callout)
                            .foregroundColor(.blue)
                            .underline()
                            .lineLimit(1)
                            .truncationMode(.middle)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .shadow(radius: 1)
                
                Spacer(minLength: 20)
            }
            .padding(.horizontal)
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}


