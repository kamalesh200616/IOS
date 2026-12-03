
import SwiftUI
import SwiftData

@main
struct VocabularyTrainerApp: App {

    @AppStorage("appAppearance")
    private var appAppearance = "System"

    @State private var authManager = AuthManager()

    var body: some Scene {

        WindowGroup {

            Group {

                if authManager.isLoggedIn {
                    ContentView()
                } else {
                    LoginView()
                }
            }
            .environment(authManager)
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
