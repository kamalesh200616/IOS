
import SwiftUI
import SwiftData

@main
struct VocabularyTrainerApp: App {

    @AppStorage("appAppearance")
    private var appAppearance = "System"

    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(selectedColorScheme)
        }
        .modelContainer(for: [
            VocabularyWord.self,
            LearningStreak.self,
            QuizResult.self
        ])
    }

    private var selectedColorScheme: ColorScheme? {
        switch appAppearance {
        case "Light":
            return .light
        case "Dark":
            return .dark
        default:
            return nil
        }
    }
}
