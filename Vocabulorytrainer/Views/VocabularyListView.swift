import SwiftUI

struct VocabularyListView: View {

    @Environment(VocabularyViewModel.self) private var viewModel
    @State private var showDeleteConfirmation = false
    @State private var wordToDelete: VocabularyWord?

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Picker(
                        "Category",
                        selection: Bindable(viewModel).selectedCategory
                    ) {
                        ForEach(viewModel.categories, id: \.self) { category in
                            Text(category).tag(category)
                        }
                    }
                }

                ForEach(viewModel.filteredWords) { word in
                    VStack(alignment: .leading, spacing: 10) {

                        HStack {
                            Text(word.word)
                                .font(.headline)

                            Spacer()

                            Text(word.status)
                                .font(.caption)
                                .padding(8)
                                .background(statusColor(word.status).opacity(0.15))
                                .foregroundStyle(statusColor(word.status))
                                .clipShape(Capsule())
                        }

                        Text(word.meaning)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        Text(word.category)
                            .font(.caption)
                            .foregroundStyle(.gray)

                        Text(word.example)
                            .font(.footnote)
                            .foregroundStyle(.secondary)

                        HStack {
                            Menu {
                                Button("New") {
                                    viewModel.updateStatus(for: word, status: "New")
                                }
                                Button("Reviewing") {
                                    viewModel.updateStatus(for: word, status: "Reviewing")
                                }
                                Button("Mastered") {
                                    viewModel.updateStatus(for: word, status: "Mastered")
                                }
                            } label: {
                                Label("Update Status", systemImage: "arrow.triangle.2.circlepath")
                                    .font(.caption)
                            }

                            Spacer()

                            NavigationLink {
                                WordDetailView(word: word)
                                    .environment(viewModel)
                            } label: {
                                Label("View Details", systemImage: "arrow.right.circle")
                                    .font(.caption)
                            }
                        }
                    }
                    .padding(.vertical, 5)
                }
                .onDelete { indexSet in
                    if let index = indexSet.first {
                        wordToDelete = viewModel.filteredWords[index]
                        showDeleteConfirmation = true
                    }
                }
            }
            .confirmationDialog(
                "Are you sure you want to delete this word?",
                isPresented: $showDeleteConfirmation,
                titleVisibility: .visible
            ) {
                Button("Delete", role: .destructive) {
                    if let word = wordToDelete {
                        viewModel.deleteWord(word)
                    }
                    wordToDelete = nil
                }

                Button("Cancel", role: .cancel) {
                    wordToDelete = nil
                }
            }
            .searchable(
                text: Bindable(viewModel).searchText,
                prompt: "Search words or meanings"
            )
            .navigationTitle("My Vocabulary")
        }
    }

    private func statusColor(_ status: String) -> Color {
        switch status {
        case "New":
            return .orange
        case "Reviewing":
            return .blue
        case "Mastered":
            return .green
        default:
            return .gray
        }
    }
}
