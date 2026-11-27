
import SwiftUI
import SwiftData

@main
struct VocabularyTrainerApp: App {

    var body: some Scene {

        WindowGroup {

            ContentView()

        }
        .modelContainer(for: VocabularyWord.self)
    }
}

