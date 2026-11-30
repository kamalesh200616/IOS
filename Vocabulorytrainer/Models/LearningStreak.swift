import Foundation
import SwiftData

@Model
final class LearningStreak {

    var id: UUID
    var currentStreak: Int
    var longestStreak: Int
    var lastLearningDate: Date?

    init() {
        self.id = UUID()
        self.currentStreak = 0
        self.longestStreak = 0
        self.lastLearningDate = nil
    }
}
