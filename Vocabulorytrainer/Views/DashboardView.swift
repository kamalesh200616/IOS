
import SwiftUI
import SwiftData

struct DashboardView: View {

    @Environment(\.modelContext) private var modelContext

    @State private var viewModel: VocabularyViewModel?

    @State private var showAddWord = false
    @State private var showVocabularyList = false
    @State private var showFlashcards = false
    @State private var showWordOfTheDay = false
    @State private var showQuiz = false
    @State private var showQuizHistory = false
    @State private var showAchievements = false
    @State private var showSettings = false
    @State private var notificationsEnabled = false
    @Environment(AuthManager.self) private var authManager

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 20) {

                    // Welcome Section
                    VStack(alignment: .leading, spacing: 8) {

                        Text("Welcome Back!")
                            .font(.largeTitle)
                            .fontWeight(.bold)

                        Text("Continue your vocabulary learning journey.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    // Add Word Button
                    Button {
                        showAddWord = true
                    } label: {
                        dashboardButton(
                            "Add New Word",
                            icon: "plus.circle.fill",
                            color: .blue
                        )
                    }

                    // Vocabulary List Button
                    Button {
                        showVocabularyList = true
                    } label: {
                        dashboardButton(
                            "My Vocabulary",
                            icon: "list.bullet.rectangle",
                            color: .green
                        )
                    }

                    // Flashcard Button
                    Button {
                        showFlashcards = true
                    } label: {
                        dashboardButton(
                            "Practice Flashcards",
                            icon: "rectangle.on.rectangle",
                            color: .orange
                        )
                    }

                    // Word of the Day Button
                    Button {
                        showWordOfTheDay = true
                    } label: {
                        dashboardButton(
                            "Word of the Day",
                            icon: "sun.max.fill",
                            color: .purple
                        )
                    }

                    // Quiz Button
                    Button {
                        showQuiz = true
                    } label: {
                        dashboardButton(
                            "Start Quiz",
                            icon: "questionmark.circle.fill",
                            color: .pink
                        )
                    }

                    // Quiz History Button
                    Button {
                        showQuizHistory = true
                    } label: {
                        dashboardButton(
                            "Quiz History",
                            icon: "clock.arrow.circlepath",
                            color: .indigo
                        )
                    }

                    // Achievements Button
                    Button {
                        showAchievements = true
                    } label: {
                        dashboardButton(
                            "My Achievements",
                            icon: "medal.fill",
                            color: .yellow
                        )
                    }

                    // Daily Reminder Button
                    Button {

                        if notificationsEnabled {

                            NotificationService.shared.cancelDailyReminder()
                            notificationsEnabled = false

                        } else {

                            NotificationService.shared.requestPermission { granted in

                                if granted {

                                    NotificationService.shared.scheduleDailyReminder(
                                        hour: 19,
                                        minute: 0
                                    )

                                    notificationsEnabled = true
                                }
                            }
                        }

                    } label: {

                        dashboardButton(
                            notificationsEnabled
                                ? "Disable Daily Reminder"
                                : "Enable Daily Reminder",
                            icon: "bell.fill",
                            color: .indigo
                        )
                    }

                    // Settings Button
                    Button {
                        showSettings = true
                    } label: {
                        dashboardButton(
                            "Settings",
                            icon: "gearshape.fill",
                            color: .gray
                        )
                    }
                    
                    Button {
                        authManager.logout()
                    } label: {
                        dashboardButton(
                            "Logout",
                            icon: "rectangle.portrait.and.arrow.right",
                            color: .red
                        )
                    }


                    // Total Words
                    HStack {

                        Image(systemName: "book.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.blue)

                        VStack(alignment: .leading) {

                            Text("Total Words")
                                .font(.subheadline)

                            Text("\(viewModel?.words.count ?? 0)")
                                .font(.title)
                                .fontWeight(.bold)
                        }

                        Spacer()
                    }
                    .padding()
                    .background(Color.blue.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 15))

                    // Daily Learning Goal
                    Text("Daily Learning Goal")
                        .font(.title2)
                        .fontWeight(.bold)

                    VStack(alignment: .leading, spacing: 10) {

                        HStack {

                            Text("Today's Target")
                                .font(.headline)

                            Spacer()

                            Text("\(viewModel?.wordsAddedToday ?? 0) / \(viewModel?.dailyGoal ?? 5)")
                                .font(.headline)
                                .foregroundStyle(.blue)
                        }

                        ProgressView(
                            value: viewModel?.dailyProgress ?? 0
                        )
                        .tint(.blue)

                        Text("Keep learning! Add 5 new words every day.")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    .background(Color.blue.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 15))

                    // Learning Streak
                    HStack(spacing: 15) {

                        Image(systemName: "flame.fill")
                            .font(.system(size: 35))
                            .foregroundStyle(.orange)

                        VStack(alignment: .leading, spacing: 5) {

                            Text("Current Streak")
                                .font(.headline)

                            Text("\(viewModel?.currentStreak ?? 0) Days")
                                .font(.title2)
                                .fontWeight(.bold)

                            Text("Longest: \(viewModel?.longestStreak ?? 0) Days")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()
                    }
                    .padding()
                    .background(Color.orange.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 15))

                    // Learning Progress
                    Text("Learning Progress")
                        .font(.title2)
                        .fontWeight(.bold)

                    HStack(spacing: 12) {

                        statusCard(
                            title: "New",
                            count: countFor("New"),
                            color: .orange
                        )

                        statusCard(
                            title: "Reviewing",
                            count: countFor("Reviewing"),
                            color: .blue
                        )

                        statusCard(
                            title: "Mastered",
                            count: countFor("Mastered"),
                            color: .green
                        )
                    }

                    // Recently Added
                    Text("Recently Added")
                        .font(.title2)
                        .fontWeight(.bold)

                    if let recentWords = viewModel?.words.prefix(5),
                       !recentWords.isEmpty {

                        ForEach(recentWords) { word in

                            HStack {

                                VStack(alignment: .leading, spacing: 5) {

                                    Text(word.word)
                                        .font(.headline)

                                    Text(word.meaning)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }

                                Spacer()

                                Text(word.status)
                                    .font(.caption)
                                    .padding(8)
                                    .background(Color.blue.opacity(0.1))
                                    .clipShape(Capsule())
                            }
                            .padding()
                            .background(Color.gray.opacity(0.08))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }

                    } else {

                        Text("No vocabulary words added yet.")
                            .foregroundStyle(.secondary)
                    }
                }
                .padding()
            }
            .navigationTitle("Dashboard")

            // MARK: Navigation Destinations

            .navigationDestination(isPresented: $showAddWord) {

                if let viewModel = viewModel {
                    AddWordView()
                        .environment(viewModel)
                }
            }

            .navigationDestination(isPresented: $showVocabularyList) {

                if let viewModel = viewModel {
                    VocabularyListView()
                        .environment(viewModel)
                }
            }

            .navigationDestination(isPresented: $showFlashcards) {

                if let viewModel = viewModel {
                    FlashcardView()
                        .environment(viewModel)
                }
            }

            .navigationDestination(isPresented: $showWordOfTheDay) {

                if let viewModel = viewModel {
                    WordOfTheDayView()
                        .environment(viewModel)
                }
            }

            .navigationDestination(isPresented: $showQuiz) {

                if let viewModel = viewModel {
                    QuizView()
                        .environment(viewModel)
                }
            }

            .navigationDestination(isPresented: $showQuizHistory) {

                QuizHistoryView()
            }

            .navigationDestination(isPresented: $showAchievements) {

                if let viewModel = viewModel {
                    AchievementsView()
                        .environment(viewModel)
                }
            }

            .navigationDestination(isPresented: $showSettings) {

                SettingsView()
            }
        }

        .onAppear {

            if viewModel == nil {

                viewModel = VocabularyViewModel(
                    modelContext: modelContext
                )
            }
        }
    }

    // MARK: Dashboard Button Design

    private func dashboardButton(
        _ title: String,
        icon: String,
        color: Color
    ) -> some View {

        Label(title, systemImage: icon)
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding()
            .background(color)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    // MARK: Count Words by Status

    private func countFor(_ status: String) -> Int {

        viewModel?.words.filter {
            $0.status == status
        }.count ?? 0
    }

    // MARK: Reusable Status Card

    private func statusCard(
        title: String,
        count: Int,
        color: Color
    ) -> some View {

        VStack(spacing: 10) {

            Text(title)
                .font(.caption)
                .fontWeight(.medium)

            Text("\(count)")
                .font(.title2)
                .fontWeight(.bold)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 18)
        .background(color.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
