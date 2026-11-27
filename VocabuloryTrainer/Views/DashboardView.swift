
import SwiftUI
import SwiftData

struct DashboardView: View {

    // MARK: - Environment

    @Environment(\.modelContext) private var modelContext

    // MARK: - State Variables

    @State private var viewModel: VocabularyViewModel?
    @State private var showAddWord = false
    @State private var showVocabularyList = false
    // MARK: - Body

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 20) {

                    // MARK: - Welcome Section

                    VStack(alignment: .leading, spacing: 8) {

                        Text("Welcome Back!")
                            .font(.largeTitle)
                            .fontWeight(.bold)

                        Text("Continue your vocabulary learning journey.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    // MARK: - Add Word Button
                    

                    Button {
                        showAddWord = true
                    } label: {

                        Label(
                            "Add New Word",
                            systemImage: "plus.circle.fill"
                        )
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundStyle(.white)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 12)
                        )
                    }
                    Button {
                        showVocabularyList = true
                    } label: {

                        Label(
                            "My Vocabulary",
                            systemImage: "list.bullet.rectangle"
                        )
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    // MARK: - Total Words Card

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
                    .clipShape(
                        RoundedRectangle(cornerRadius: 15)
                    )

                    // MARK: - Learning Progress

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

                    // MARK: - Recently Added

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
                            .clipShape(
                                RoundedRectangle(cornerRadius: 12)
                            )
                        }

                    } else {

                        Text("No vocabulary words added yet.")
                            .foregroundStyle(.secondary)
                    }
                }
                .padding()
            }
            .navigationTitle("Dashboard")

            // MARK: - Navigation Destination

            .navigationDestination(isPresented: $showAddWord) {

                if let viewModel = viewModel {

                    AddWordView()
                        .environment(viewModel)
                }
            }
            .navigationDestination(
                isPresented: $showVocabularyList
            ) {
                if let viewModel = viewModel {

                    VocabularyListView()
                        .environment(viewModel)
                }
            }        }

        // MARK: - Initialize ViewModel

        .onAppear {

            if viewModel == nil {

                viewModel = VocabularyViewModel(
                    modelContext: modelContext
                )
            }
        }
    }

    // MARK: - Count Words Based on Status

    private func countFor(_ status: String) -> Int {

        viewModel?.words.filter {
            $0.status == status
        }.count ?? 0
    }

    // MARK: - Reusable Status Card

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
        .clipShape(
            RoundedRectangle(cornerRadius: 12)
        )
    }
}
