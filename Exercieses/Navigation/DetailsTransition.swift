//
//  DetailsTransition.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 10/1/25.
//

import Foundation

public struct DetailsTransition: Hashable {
    let id = UUID()
    let record: ExercieseRecord
    let exerceise: Exercies?
}

