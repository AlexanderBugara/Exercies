//
//  ExercieseRecordDetailsPresenter.swift
//  ExerciesesTests
//
//  Created by Oleksandr Buhara on 9/29/25.
//

import Foundation

public struct ExercieseRecordDetailViewModel: Hashable {
    public let exerciesTitle: String
    public let description: String
    public let uploadMethod: String
    public let status: String
    public let videoURL: String
    
    init(exerciesTitle: String, description: String, uploadMethod: String, status: String, videoURL: String) {
        self.exerciesTitle = exerciesTitle
        self.description = description
        self.uploadMethod = uploadMethod
        self.status = status
        self.videoURL = videoURL
    }
}

public final class ExercieseRecordDetailsPresenter {
    public static var title: String {
        NSLocalizedString("EXERCIESE_DETILES",
                          tableName: "Records",
                          bundle: Bundle(for: Self.self),
                          comment: "Record details")
    }
    
    public static func map(
        _ record: ExercieseRecord,
        _ exerciese: Exercies,
        currentDate: Date = Date(),
        calendar: Calendar = .current,
        locale: Locale = .current
    ) -> ExercieseRecordDetailViewModel {
        let formatter = RelativeDateTimeFormatter()
        formatter.calendar = calendar
        formatter.locale = locale
        
        return ExercieseRecordDetailViewModel(
            exerciesTitle: exerciese.title,
            description: exerciese.description,
            uploadMethod: record.uploadMethod,
            status: record.status,
            videoURL: record.videoUrl)
    }
}
