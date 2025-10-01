//
//  FeedUIComposer.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/30/25.
//

import SwiftUI

public final class DetailsUIComposer {
    private init() {}
    public static func feedComposedWith(_ model: DetailModel) -> AnyView {
        AnyView(DetailView(model: model))
    }

}
