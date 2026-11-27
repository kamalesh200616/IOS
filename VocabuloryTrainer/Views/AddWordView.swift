

import SwiftUI

struct AddWordView: View {

    @Environment(\.dismiss) private var dismiss

    @Environment(VocabularyViewModel.self) private var viewModel

    @State private var word = ""
    @State private var category = "Everyday"
    @State private var meaning = ""
    @State private var example = ""

    let categories = [
        "Greetings",
        "Travel",
        "Business",
        "Everyday"
    ]

    var body: some View {

        NavigationStack {

            Form {

                Section("Word Information") {

                    TextField("Enter Word", text: $word)

                    Picker("Category", selection: $category) {
                        ForEach(categories, id: \.self) { item in
                            Text(item)
                        }
                    }

                    TextField("Enter Meaning", text: $meaning)

                    TextField(
                        "Example Sentence",
                        text: $example,
                        axis: .vertical
                    )
                }

                Section {

                    Button("Save Word") {

                        viewModel.addWord(
                            word: word.trimmingCharacters(in: .whitespacesAndNewlines),
                            category: category,
                            meaning: meaning.trimmingCharacters(in: .whitespacesAndNewlines),
                            example: example.trimmingCharacters(in: .whitespacesAndNewlines)
                        )

                        dismiss()
                    }
                    .disabled(
                        word.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
                        meaning.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                    )
                }
            }
            .navigationTitle("Add Vocabulary")
        }
    }
}
