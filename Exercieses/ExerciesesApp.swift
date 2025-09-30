//
//  ExerciesesApp.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import SwiftUI

@main
struct ExerciesesApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            FeedUIComposer.feedComposedWith(loader: loader, selection: {_ in })
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
    
    func loader() async -> Result<[(ExercieseRecord, Exercies)], Error> {
        return .success([
            (ExercieseRecord(
                id: "1",
                exerciseId: "1",
                timestamp: Date(), 
                videoUrl: "video url",
                uploadMethod: "upload",
                status: "status"), 
             Exercies(
                id: "1",
                title: "title",
                description: "description"))]
        )
    }
}
