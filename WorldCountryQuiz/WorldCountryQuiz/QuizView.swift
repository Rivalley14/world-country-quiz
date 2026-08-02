import SwiftUI

struct QuizView: View {
    @StateObject private var viewModel = QuizViewModel()
    @State private var selectedMode: QuizMode?

    var body: some View {
        NavigationStack {
            Group {
                if let mode = selectedMode {
                    if viewModel.isFinished {
                        resultView(mode: mode)
                    } else {
                        quizBody
                    }
                } else {
                    modePicker
                }
            }
            .safeAreaInset(edge: .bottom) {
                if selectedMode == nil {
                    BannerAdView()
                }
            }
            .navigationTitle("クイズ")
        }
    }

    private var modePicker: some View {
        VStack(spacing: 24) {
            Image(systemName: "globe")
                .font(.system(size: 64))
                .foregroundStyle(.tint)
            Text("モードを選んでね")
                .font(.title2.bold())
            ForEach(QuizMode.allCases) { mode in
                Button {
                    selectedMode = mode
                    viewModel.start(mode: mode)
                } label: {
                    Text(mode.rawValue)
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.accentColor.opacity(0.15))
                        .foregroundStyle(Color.accentColor)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
            }
            .padding(.horizontal)
            Spacer()
        }
        .padding(.top, 60)
    }

    private var quizBody: some View {
        VStack(spacing: 28) {
            Text(viewModel.progressText)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            if let question = viewModel.currentQuestion {
                Text(viewModel.promptLabel(for: question.answer))
                    .font(.system(size: 96))
                    .lineLimit(1)
                    .minimumScaleFactor(0.2)
                    .frame(height: 140)
                    .padding(.horizontal)

                VStack(spacing: 12) {
                    ForEach(question.choices) { choice in
                        choiceButton(choice)
                    }
                }
                .padding(.horizontal)
            }

            Spacer()

            if viewModel.selectedChoiceID != nil {
                Button {
                    viewModel.advance()
                } label: {
                    Text("次へ")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.accentColor)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .padding(.horizontal)
                .padding(.bottom)
            }
        }
        .padding(.top, 24)
    }

    private func choiceButton(_ choice: Country) -> some View {
        let selected = viewModel.selectedChoiceID
        let isSelected = selected == choice.id
        let isCorrect = viewModel.isCorrectChoice(choice)

        var background = Color(.secondarySystemBackground)
        if selected != nil {
            if isCorrect {
                background = .green.opacity(0.25)
            } else if isSelected {
                background = .red.opacity(0.25)
            }
        }

        return Button {
            viewModel.select(choice)
        } label: {
            Text(viewModel.choiceLabel(choice))
                .font(.headline)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .frame(maxWidth: .infinity)
                .padding()
                .background(background)
                .clipShape(RoundedRectangle(cornerRadius: 14))
        }
        .disabled(selected != nil)
        .foregroundStyle(.primary)
    }

    private func resultView(mode: QuizMode) -> some View {
        VStack(spacing: 20) {
            Spacer()
            Image(systemName: "star.fill")
                .font(.system(size: 56))
                .foregroundStyle(.yellow)
            Text("結果発表")
                .font(.title.bold())
            Text("\(viewModel.score) / \(viewModel.questions.count)")
                .font(.system(size: 48, weight: .bold))
            Text("自己ベスト: \(viewModel.bestScore)")
                .foregroundStyle(.secondary)
            Spacer()
            VStack(spacing: 12) {
                Button {
                    viewModel.start(mode: mode)
                } label: {
                    Text("もう一度挑戦")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.accentColor)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                Button {
                    selectedMode = nil
                } label: {
                    Text("モード選択に戻る")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                }
            }
            .padding(.horizontal)
            .padding(.bottom)
        }
    }
}

#Preview {
    QuizView()
}
