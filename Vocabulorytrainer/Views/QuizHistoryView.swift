
import SwiftUI
import SwiftData

struct QuizHistoryView: View {

    @Query(sort: \QuizResult.date, order: .reverse)
    private var results: [QuizResult]

    private var averageScore: Double {
        guard !results.isEmpty else { return 0 }

        let total = results.reduce(0.0) {
            $0 + $1.percentage
        }

        return total / Double(results.count)
    }

    private var highestScore: Int {
        results.map { $0.score }.max() ?? 0
    }

    var body: some View {
        NavigationStack {
            List {

                // Summary Section
                Section("Quiz Statistics") {

                    HStack {
                        statisticCard(
                            title: "Total Quizzes",
                            value: "\(results.count)",
                            icon: "book.fill",
                            color: .blue
                        )

                        statisticCard(
                            title: "Highest Score",
                            value: "\(highestScore)",
                            icon: "trophy.fill",
                            color: .orange
                        )
                    }

                    HStack {
                        statisticCard(
                            title: "Average Score",
                            value: "\(Int(averageScore))%",
                            icon: "chart.bar.fill",
                            color: .green
                        )
                    }
                }

                // Quiz History
                Section("Recent Quiz Results") {

                    if results.isEmpty {
                        ContentUnavailableView(
                            "No Quiz History",
                            systemImage: "clock",
                            description: Text("Complete a quiz to see your results here.")
                        )
                    } else {

                        ForEach(results) { result in
                            HStack(spacing: 15) {

                                Image(systemName: "trophy.fill")
                                    .font(.title2)
                                    .foregroundStyle(.orange)

                                VStack(alignment: .leading, spacing: 5) {

                                    Text("Quiz Score")
                                        .font(.headline)

                                    Text(result.date.formatted(
                                        date: .abbreviated,
                                        time: .shortened
                                    ))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                }

                                Spacer()

                                VStack(alignment: .trailing, spacing: 5) {
                                    Text("\(result.score)/\(result.totalQuestions)")
                                        .font(.headline)

                                    Text("\(Int(result.percentage))%")
                                        .font(.caption)
                                        .foregroundStyle(.green)
                                }
                            }
                            .padding(.vertical, 5)
                        }
                    }
                }
            }
            .navigationTitle("Quiz History")
        }
    }

    // Statistics Card
    private func statisticCard(
        title: String,
        value: String,
        icon: String,
        color: Color
    ) -> some View {

        VStack(alignment: .leading, spacing: 10) {

            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(color)

            Text(value)
                .font(.title2)
                .fontWeight(.bold)

            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(color.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

