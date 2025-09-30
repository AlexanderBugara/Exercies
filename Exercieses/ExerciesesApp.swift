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
        return .success([])
    }
}
