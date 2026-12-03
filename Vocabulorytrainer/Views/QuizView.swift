import SwiftUI
import SwiftData

struct QuizView: View {

    @Environment(VocabularyViewModel.self) private var viewModel
    @Environment(\.modelContext) private var modelContext

    @State private var questions: [VocabularyWord] = []
    @State private var options: [String] = []
    @State private var currentIndex = 0
    @State private var selectedAnswer: String?
    @State private var score = 0
    @State private var quizFinished = false

    var body: some View {
        VStack(spacing: 25) {

            Text("Vocabulary Quiz")
                .font(.largeTitle)
                .fontWeight(.bold)

            if viewModel.words.count < 4 {
                ContentUnavailableView(
                    "Not Enough Words",
                    systemImage: "book",
                    description: Text("Add at least 4 vocabulary words to start the quiz.")
                )

            } else if quizFinished {
                Spacer()

                Image(systemName: "trophy.fill")
                    .font(.system(size: 65))
                    .foregroundStyle(.orange)

                Text("Quiz Completed!")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Your Score")
                    .font(.headline)

                Text("\(score) / \(questions.count)")
                    .font(.system(size: 45, weight: .bold))
                    .foregroundStyle(.blue)

                Button("Restart Quiz") {
                    startQuiz()
                }
                .buttonStyle(.borderedProminent)

                Spacer()

            } else if !questions.isEmpty {

                Text("Question \(currentIndex + 1) / \(questions.count)")
                    .font(.headline)
                    .foregroundStyle(.secondary)

                ProgressView(
                    value: Double(currentIndex + 1),
                    total: Double(questions.count)
                )

                Text("What is the meaning of this word?")
                    .font(.headline)

                Text(questions[currentIndex].word)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding()

                VStack(spacing: 12) {
                    ForEach(options, id: \.self) { option in
                        Button {
                            selectAnswer(option)
                        } label: {
                            HStack {
                                Text(option)
                                    .multilineTextAlignment(.leading)

                                Spacer()

                                if selectedAnswer == option {
                                    Image(systemName:
                                        option == questions[currentIndex].meaning
                                        ? "checkmark.circle.fill"
                                        : "xmark.circle.fill"
                                    )
                                }
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(optionColor(option))
                            .foregroundStyle(.primary)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        .disabled(selectedAnswer != nil)
                    }
                }

                if selectedAnswer != nil {
                    Text(
                        selectedAnswer == questions[currentIndex].meaning
                        ? "Correct Answer!"
                        : "Correct answer: \(questions[currentIndex].meaning)"
                    )
                    .font(.headline)
                    .foregroundStyle(
                        selectedAnswer == questions[currentIndex].meaning
                        ? .green : .red
                    )

                    Button(currentIndex == questions.count - 1 ? "Finish Quiz" : "Next Question") {
                        nextQuestion()
                    }
                    .buttonStyle(.borderedProminent)
                }

                Spacer()

            } else {
                ProgressView("Preparing Quiz...")
            }
        }
        .padding()
        .onAppear {
            if questions.isEmpty {
                startQuiz()
            }
        }
    }

    private func startQuiz() {
        questions = Array(viewModel.words.shuffled().prefix(10))
        currentIndex = 0
        score = 0
        selectedAnswer = nil
        quizFinished = false
        prepareOptions()
    }

    private func prepareOptions() {
        guard !questions.isEmpty else { return }

        let correctAnswer = questions[currentIndex].meaning

        let otherAnswers = viewModel.words
            .filter { $0.id != questions[currentIndex].id }
            .map { $0.meaning }
            .filter { $0 != correctAnswer }

        options = Array(Set([correctAnswer] + otherAnswers.shuffled().prefix(3)))
            .shuffled()
    }

    private func selectAnswer(_ answer: String) {
        selectedAnswer = answer

        if answer == questions[currentIndex].meaning {
            score += 1
        }
    }

    private func nextQuestion() {
        if currentIndex < questions.count - 1 {
            currentIndex += 1
            selectedAnswer = nil
            prepareOptions()
        } else {
            saveQuizResult()
            quizFinished = true
        }
    }
    // Save Quiz Result
    private func saveQuizResult() {
        let result = QuizResult(
            score: score,
            totalQuestions: questions.count
        )

        modelContext.insert(result)

        do {
            try modelContext.save()
            print("Quiz result saved successfully")
        } catch {
            print("Quiz save error: \(error)")
        }
    }

    private func optionColor(_ option: String) -> Color {
        guard let selectedAnswer = selectedAnswer else {
            return Color.gray.opacity(0.12)
        }

        if option == questions[currentIndex].meaning {
            return Color.green.opacity(0.2)
        }

        if option == selectedAnswer {
            return Color.red.opacity(0.2)
        }

        return Color.gray.opacity(0.12)
    }
}

