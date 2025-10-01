//
//  FeedPresenter.swift
//  Exercieses
//
//  Created by Oleksandr Buhara on 9/30/25.
//

import Foundation
public final class FeedPresenter {
    public static func map(
        _ record: ExercieseRecord,
        exerceise: Exercies?,
        currentDate: Date = Date(),
        calendar: Calendar = .current,
        locale: Locale = .current) -> ExercieseRecordViewModel {
            let formatter = RelativeDateTimeFormatter()
            formatter.calendar = calendar
            formatter.locale = locale
            return ExercieseRecordViewModel(
                id: record.id,
                exerciesTitle: exerceise?.title ?? "",
                timestamp: formatter.localizedString(for: record.timestamp, relativeTo: currentDate),
                status: record.status)
        }
}
