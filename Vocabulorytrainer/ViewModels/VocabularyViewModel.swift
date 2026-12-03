import Foundation
import SwiftData
import Observation

@MainActor
@Observable
final class VocabularyViewModel {

    private var modelContext: ModelContext
    private var streak: LearningStreak?
    // Fetch or create learning streak
    func fetchStreak() {
        do {
            let descriptor = FetchDescriptor<LearningStreak>()
            let results = try modelContext.fetch(descriptor)

            if let existingStreak = results.first {
                streak = existingStreak
            } else {
                let newStreak = LearningStreak()
                modelContext.insert(newStreak)
                try modelContext.save()
                streak = newStreak
            }
        } catch {
            print("Streak Error: \(error)")
        }
    }
    // Update Learning Streak
    func updateStreak() {
        guard let streak = streak else {
            fetchStreak()
            updateStreak()
            return
        }

        let today = Calendar.current.startOfDay(for: Date())

        if let lastDate = streak.lastLearningDate {
            let lastDay = Calendar.current.startOfDay(for: lastDate)

            if Calendar.current.isDate(lastDay, inSameDayAs: today) {
                return
            }

            if let difference = Calendar.current.dateComponents(
                [.day],
                from: lastDay,
                to: today
            ).day {

                if difference == 1 {
                    streak.currentStreak += 1
                } else {
                    streak.currentStreak = 1
                }
            }
        } else {
            streak.currentStreak = 1
        }

        streak.lastLearningDate = today

        streak.longestStreak = max(
            streak.longestStreak,
            streak.currentStreak
        )

        saveData()
    }

    var words: [VocabularyWord] = []
    var searchText = ""
    var selectedCategory = "All"

    let categories = [
        "All",
        "Greetings",
        "Travel",
        "Business",
        "Everyday"
    ]
    // Learning Streak Properties
    var currentStreak: Int {
        streak?.currentStreak ?? 0
    }

    var longestStreak: Int {
        streak?.longestStreak ?? 0
    }
    // Quiz Achievement
    var hasPerfectQuiz: Bool {
        do {
            let descriptor = FetchDescriptor<QuizResult>()
            let results = try modelContext.fetch(descriptor)

            return results.contains {
                $0.score == $0.totalQuestions &&
                $0.totalQuestions > 0
            }
        } catch {
            print("Quiz Result Error: \(error)")
            return false
        }
    }

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        fetchWords()
        fetchStreak()
    }

    // Fetch words
    func fetchWords() {
        do {
            let descriptor = FetchDescriptor<VocabularyWord>(
                sortBy: [
                    SortDescriptor(\.dateAdded, order: .reverse)
                ]
            )

            words = try modelContext.fetch(descriptor)

        } catch {
            print("Fetch Error: \(error)")
        }
    }
   
    // Daily Learning Goal
    let dailyGoal = 5

    var wordsAddedToday: Int {
        words.filter {
            Calendar.current.isDateInToday($0.dateAdded)
        }.count
    }

    var dailyProgress: Double {
        min(Double(wordsAddedToday) / Double(dailyGoal), 1.0)
    }
    // Word of the Day
    var wordOfTheDay: VocabularyWord? {
        guard !words.isEmpty else {
            return nil
        }

        let today = Calendar.current.startOfDay(for: Date())
        let dayNumber = Calendar.current.ordinality(
            of: .day,
            in: .era,
            for: today
        ) ?? 0

        let index = dayNumber % words.count

        return words[index]
    }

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

    // Add word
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
        updateStreak()
    }
    // Edit Word
    func editWord(
        _ word: VocabularyWord,
        meaning: String,
        example: String
    ) {
        word.meaning = meaning
        word.example = example
        saveData()
    }

    // Delete word
    func deleteWord(_ word: VocabularyWord) {
        modelContext.delete(word)
        saveData()
    }

    // Update status
    func updateStatus(for word: VocabularyWord, status: String) {
        word.status = status
        saveData()
    }

    // Save data
    private func saveData() {
        do {
            try modelContext.save()
            fetchWords()
        } catch {
            print("Save Error: \(error)")
        }
    }
}
