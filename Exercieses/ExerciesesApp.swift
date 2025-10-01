//
//  ExerciesesApp.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import SwiftUI

final class AppModel: ObservableObject {
    let baseURL = URL(string: "https://google.com")!
    lazy var client: URLSessionHTTPClient = {
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [URLProtocolStub.self]
        return URLSessionHTTPClient(
            session: URLSession(configuration: config))
    }()
}

@main
struct ExerciesesApp: App {
    let persistenceController = PersistenceController.shared
    @StateObject var viewModel = AppModel()
    @State var navigationPath = NavigationPath()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $navigationPath) {
                FeedUIComposer.feedComposedWith(
                    baseURL: viewModel.baseURL,
                    navigationPath: $navigationPath,
                    loader: loader,
                    selection: { record, exercie  in
                        navigationPath.append(DetailsTransition(
                            record: record,
                            exerceise: exercie))
                    }).navigationDestination(
                        for: DetailsTransition.self,
                        destination: detailes)
            }
        }
    }
    
    private func detailes(_ transition: DetailsTransition) -> AnyView {
        DetailsUIComposer.feedComposedWith(
            DetailModel(
                title: transition.exerceise?.title ?? "",
                description: transition.exerceise?.description ?? "",
                uploadMethod: transition.record.uploadMethod,
                status: transition.record.status,
                videoURL: URL(string: transition.record.videoUrl)!)
        )
    }
    
    func loader() async -> Result<[(ExercieseRecord, Exercies?)], Error> {
        let loader = FeedRemoteLoader(
            client: viewModel.client,
            baseURL: { viewModel.baseURL })
        do {
            let url = ExerciseRecordsEndpoint.list.url(baseURL: viewModel.baseURL)
            let result = try await loader.loadFeed(from: url)
            return .success(result)
        } catch {
            return .failure(error)
        }
    }
}
