import Foundation
import SwiftData

@Model
final class QuizResult {

    var id: UUID
    var score: Int
    var totalQuestions: Int
    var date: Date

    init(score: Int, totalQuestions: Int) {
        self.id = UUID()
        self.score = score
        self.totalQuestions = totalQuestions
        self.date = Date()
    }

    var percentage: Double {
        guard totalQuestions > 0 else { return 0 }
        return Double(score) / Double(totalQuestions) * 100
    }
}
