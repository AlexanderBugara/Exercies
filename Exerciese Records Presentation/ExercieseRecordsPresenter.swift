//
//  ExercieseRecordsPresenter.swift
//  ExerciesesTests
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import Foundation
public struct ExercieseRecordsViewModel {
    public let records: [ExercieseRecordViewModel]
}

public struct ExercieseRecordViewModel: Hashable {
    public let exerciesTitle: String
    public let timestamp: String
    public let status: String
    
    public init(exerciesTitle: String, timestamp: String, status: String) {
        self.exerciesTitle = exerciesTitle
        self.timestamp = timestamp
        self.status = status
    }
}

public final class ExercieseRecordsPresenter {
    public static var title: String {
        NSLocalizedString("EXERCIESE_RECORDS",
                          tableName: "Records",
                          bundle: Bundle(for: Self.self),
                          comment: "Exerciese Records")
    }
    
    public static func map(
        _ records: [ExercieseRecord],
        _ exercieses: [String: Exercies],
        currentDate: Date = Date(),
        calendar: Calendar = .current,
        locale: Locale = .current
    ) -> ExercieseRecordsViewModel {
        let formatter = RelativeDateTimeFormatter()
        formatter.calendar = calendar
        formatter.locale = locale
        
        return ExercieseRecordsViewModel(records: records.map { record in
            ExercieseRecordViewModel(
                exerciesTitle: exercieses[record.exerciseId]?.title ?? "",
                timestamp: formatter.localizedString(for: record.timestamp, relativeTo: currentDate),
                status: record.status)
        })
    }
}
