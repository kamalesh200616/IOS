import SwiftUI

struct FlashcardView: View {

    @Environment(VocabularyViewModel.self) private var viewModel

    @State private var currentIndex = 0
    @State private var showMeaning = false

    var body: some View {

        VStack(spacing: 25) {

            Text("Vocabulary Flashcards")
                .font(.largeTitle)
                .fontWeight(.bold)

            if viewModel.words.isEmpty {

                ContentUnavailableView(
                    "No Words Available",
                    systemImage: "book",
                    description: Text("Add vocabulary words to start learning.")
                )

            } else {

                let word = viewModel.words[currentIndex]

                Spacer()

                Button {
                    showMeaning.toggle()
                } label: {

                    VStack(spacing: 20) {

                        Text(showMeaning ? "MEANING" : "WORD")
                            .font(.caption)
                            .foregroundStyle(.secondary)

                        Text(showMeaning ? word.meaning : word.word)
                            .font(.largeTitle)
                            .fontWeight(.bold)

                        Text("Tap to flip")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 280)
                    .background(Color.blue.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                }
                .buttonStyle(.plain)

                Spacer()

                HStack {

                    Button("Previous") {
                        currentIndex = max(0, currentIndex - 1)
                        showMeaning = false
                    }
                    .disabled(currentIndex == 0)

                    Spacer()

                    Text("\(currentIndex + 1) / \(viewModel.words.count)")
                        .font(.headline)

                    Spacer()

                    Button("Next") {
                        currentIndex = min(
                            viewModel.words.count - 1,
                            currentIndex + 1
                        )
                        showMeaning = false
                    }
                    .disabled(currentIndex == viewModel.words.count - 1)
                }
            }

            Spacer()
        }
        .padding()
    }
}
