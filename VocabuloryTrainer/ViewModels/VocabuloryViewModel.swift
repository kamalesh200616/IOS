
import Foundation
import SwiftData
import Observation

@MainActor
@Observable
final class VocabularyViewModel {

    private var modelContext: ModelContext

    var words: [VocabularyWord] = []

    var searchText: String = ""

    var selectedCategory: String = "All"

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        fetchWords()
    }

    // Fetch all vocabulary words
    func fetchWords() {
        do {
            let descriptor = FetchDescriptor<VocabularyWord>(
                sortBy: [SortDescriptor(\.dateAdded, order: .reverse)]
            )

            words = try modelContext.fetch(descriptor)

        } catch {
            print("Fetch Error: \(error)")
        }
    }

    // Add new vocabulary
    func addWord(
        word: String,
        category: String,
        meaning: String,
        example: String
    ) {
        let newWord = VocabularyWord(
            word: word,
            category: category,
            meaning: meaning,
            example: example
        )

        modelContext.insert(newWord)
        saveData()
    }

    // Delete vocabulary
    func deleteWord(_ word: VocabularyWord) {
        modelContext.delete(word)
        saveData()
    }

    // Update vocabulary status
    func updateStatus(
        for word: VocabularyWord,
        status: String
    ) {
        word.status = status
        saveData()
    }

    // Edit vocabulary
    func editWord(
        _ word: VocabularyWord,
        meaning: String,
        example: String
    ) {
        word.meaning = meaning
        word.example = example
        saveData()
    }

    // Search and filter vocabulary
    var filteredWords: [VocabularyWord] {

        words.filter { word in

            let matchesSearch =
                searchText.isEmpty ||
                word.word.localizedCaseInsensitiveContains(searchText) ||
                word.meaning.localizedCaseInsensitiveContains(searchText)

            let matchesCategory =
                selectedCategory == "All" ||
                word.category == selectedCategory

            return matchesSearch && matchesCategory
        }
    }

    // Save changes
    private func saveData() {
        do {
            try modelContext.save()
            fetchWords()
        } catch {
            print("Save Error: \(error)")
        }
    }
}

