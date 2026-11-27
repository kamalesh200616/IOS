import SwiftUI

struct VocabularyListView: View {

    @Environment(VocabularyViewModel.self) private var viewModel

    var body: some View {

        NavigationStack {

            List {

                ForEach(viewModel.words) { word in

                    VStack(alignment: .leading, spacing: 8) {

                        HStack {

                            Text(word.word)
                                .font(.headline)

                            Spacer()

                            Text(word.status)
                                .font(.caption)
                                .padding(8)
                                .background(Color.blue.opacity(0.12))
                                .clipShape(Capsule())
                        }

                        Text(word.meaning)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        Text(word.category)
                            .font(.caption)
                            .foregroundStyle(.gray)

                    }
                    .padding(.vertical, 5)
                }
            }
            .navigationTitle("My Vocabulary")
        }
    }
}
