import SwiftUI

struct WordDetailView: View {

    @Environment(VocabularyViewModel.self) private var viewModel
    @Environment(\.dismiss) private var dismiss

    let word: VocabularyWord

    @State private var isEditing = false
    @State private var meaning = ""
    @State private var example = ""

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                Text(word.word)
                    .font(.largeTitle)
                    .fontWeight(.bold)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Meaning")
                        .font(.headline)

                    if isEditing {
                        TextField("Enter meaning", text: $meaning, axis: .vertical)
                            .textFieldStyle(.roundedBorder)
                    } else {
                        Text(word.meaning)
                    }
                }

                Divider()

                VStack(alignment: .leading, spacing: 10) {
                    Text("Example Sentence")
                        .font(.headline)

                    if isEditing {
                        TextField("Enter example", text: $example, axis: .vertical)
                            .textFieldStyle(.roundedBorder)
                    } else {
                        Text(word.example)
                    }
                }

                Divider()

                HStack {
                    Label(word.category, systemImage: "folder")
                    Spacer()
                    Label(word.status, systemImage: "chart.bar")
                }
                .font(.subheadline)
                .foregroundStyle(.secondary)
            }
            .padding()
        }
        .navigationTitle("Word Details")
        .toolbar {
            ToolbarItem(placement: .automatic) {
                if isEditing {
                    Button("Save") {
                        viewModel.editWord(
                            word,
                            meaning: meaning,
                            example: example
                        )
                        isEditing = false
                    }
                } else {
                    Button("Edit") {
                        meaning = word.meaning
                        example = word.example
                        isEditing = true
                    }
                }
            }

            ToolbarItem(placement: .automatic) {
                if isEditing {
                    Button("Cancel") {
                        isEditing = false
                    }
                }
            }
        }
    }
}
