
import Foundation
import SwiftData

@Model
final class VocabularyWord {

    var id: UUID
    var word: String
    var category: String
    var meaning: String
    var example: String
    var dateAdded: Date
    var status: String

    init(
        word: String,
        category: String,
        meaning: String,
        example: String,
        status: String = "New"
    ) {
        self.id = UUID()
        self.word = word
        self.category = category
        self.meaning = meaning
        self.example = example
        self.dateAdded = Date()
        self.status = status
    }
}

