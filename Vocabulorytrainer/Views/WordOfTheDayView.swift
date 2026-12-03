import SwiftUI

struct WordOfTheDayView: View {

    @Environment(VocabularyViewModel.self) private var viewModel

    var body: some View {
        VStack(spacing: 25) {

            Text("Word of the Day")
                .font(.largeTitle)
                .fontWeight(.bold)

            if let word = viewModel.wordOfTheDay {

                VStack(spacing: 20) {
                    Image(systemName: "sun.max.fill")
                        .font(.largeTitle)
                        .foregroundStyle(.orange)

                    Text(word.word)
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text(word.meaning)
                        .font(.title3)
                        .multilineTextAlignment(.center)

                    Divider()

                    Text("Example Sentence")
                        .font(.headline)

                    Text(word.example)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.secondary)

                    Text(word.category)
                        .font(.caption)
                        .padding(10)
                        .background(Color.blue.opacity(0.1))
                        .clipShape(Capsule())
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.orange.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 20))

            } else {
                ContentUnavailableView(
                    "No Words Available",
                    systemImage: "book",
                    description: Text("Add vocabulary words to discover your word of the day.")
                )
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Daily Word")
    }
}
