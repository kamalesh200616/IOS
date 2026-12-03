import SwiftUI

struct AchievementsView: View {

    @Environment(VocabularyViewModel.self) private var viewModel

    var body: some View {
        NavigationStack {
            List {

                Section("Vocabulary Achievements") {

                    achievementRow(
                        title: "Beginner",
                        description: "Add 5 vocabulary words",
                        icon: "medal.fill",
                        progress: viewModel.words.count,
                        target: 5,
                        color: .brown
                    )

                    achievementRow(
                        title: "Word Collector",
                        description: "Add 25 vocabulary words",
                        icon: "book.fill",
                        progress: viewModel.words.count,
                        target: 25,
                        color: .gray
                    )

                    achievementRow(
                        title: "Vocabulary Master",
                        description: "Add 50 vocabulary words",
                        icon: "crown.fill",
                        progress: viewModel.words.count,
                        target: 50,
                        color: .yellow
                    )
                }

                Section("Learning Achievements") {

                    achievementRow(
                        title: "Streak Champion",
                        description: "Reach a 7-day learning streak",
                        icon: "flame.fill",
                        progress: viewModel.longestStreak,
                        target: 7,
                        color: .orange
                    )

                    achievementRow(
                        title: "Quiz Expert",
                        description: "Get 100% in a quiz",
                        icon: "trophy.fill",
                        progress: viewModel.hasPerfectQuiz ? 1 : 0,
                        target: 1,
                        color: .purple
                    )
                }
            }
            .navigationTitle("Achievements")
        }
    }

    private func achievementRow(
        title: String,
        description: String,
        icon: String,
        progress: Int,
        target: Int,
        color: Color
    ) -> some View {

        let unlocked = progress >= target

        return HStack(spacing: 15) {

            Image(systemName: icon)
                .font(.title)
                .foregroundStyle(unlocked ? color : .gray)
                .frame(width: 45, height: 45)
                .background(color.opacity(unlocked ? 0.15 : 0.05))
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 6) {

                HStack {
                    Text(title)
                        .font(.headline)

                    Spacer()

                    if unlocked {
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundStyle(.green)
                    }
                }

                Text(description)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                ProgressView(
                    value: min(Double(progress), Double(target)),
                    total: Double(target)
                )
                .tint(unlocked ? .green : .blue)

                Text("\(min(progress, target)) / \(target)")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 8)
    }
}

