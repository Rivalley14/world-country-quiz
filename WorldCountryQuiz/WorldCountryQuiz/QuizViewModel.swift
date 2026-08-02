import Foundation
import SwiftUI

enum QuizMode: String, CaseIterable, Identifiable {
    case flagToName = "国旗 → 国名"
    case nameToCapital = "国名 → 首都"
    case flagToCapital = "国旗 → 首都"

    var id: String { rawValue }
}

struct QuizQuestion {
    let answer: Country
    let choices: [Country]
}

@MainActor
final class QuizViewModel: ObservableObject {
    @Published var mode: QuizMode = .flagToName
    @Published var questions: [QuizQuestion] = []
    @Published var currentIndex: Int = 0
    @Published var score: Int = 0
    @Published var selectedChoiceID: UUID?
    @Published var isFinished: Bool = false

    private let questionCount = 10
    private var bestScoreKey: String { "bestScore_\(mode.rawValue)" }

    var bestScore: Int {
        UserDefaults.standard.integer(forKey: bestScoreKey)
    }

    var currentQuestion: QuizQuestion? {
        guard currentIndex < questions.count else { return nil }
        return questions[currentIndex]
    }

    var progressText: String {
        "\(min(currentIndex + 1, questions.count)) / \(questions.count)"
    }

    func start(mode: QuizMode) {
        self.mode = mode
        let pool = CountryData.all.shuffled()
        let picked = Array(pool.prefix(questionCount))
        questions = picked.map { answer in
            var choices = [answer]
            var candidates = CountryData.all.filter { $0.id != answer.id }
            candidates.shuffle()
            choices.append(contentsOf: candidates.prefix(3))
            choices.shuffle()
            return QuizQuestion(answer: answer, choices: choices)
        }
        currentIndex = 0
        score = 0
        selectedChoiceID = nil
        isFinished = false
    }

    func choiceLabel(_ country: Country) -> String {
        switch mode {
        case .flagToName:
            return country.nameJa
        case .nameToCapital, .flagToCapital:
            return country.capitalJa
        }
    }

    func promptLabel(for country: Country) -> String {
        switch mode {
        case .flagToName, .flagToCapital:
            return country.flag
        case .nameToCapital:
            return "\(country.flag) \(country.nameJa)"
        }
    }

    func select(_ country: Country) {
        guard selectedChoiceID == nil, let question = currentQuestion else { return }
        selectedChoiceID = country.id
        if country.id == question.answer.id {
            score += 1
            SoundPlayer.shared.playCorrect()
            switch mode {
            case .flagToName:
                SpeechService.shared.speakLocalName(of: question.answer)
            case .nameToCapital, .flagToCapital:
                SpeechService.shared.speakLocalCapitalName(of: question.answer)
            }
        } else {
            SoundPlayer.shared.playIncorrect()
        }
    }

    func isCorrectChoice(_ country: Country) -> Bool {
        currentQuestion?.answer.id == country.id
    }

    func advance() {
        selectedChoiceID = nil
        if currentIndex + 1 < questions.count {
            currentIndex += 1
        } else {
            isFinished = true
            if score > bestScore {
                UserDefaults.standard.set(score, forKey: bestScoreKey)
            }
        }
    }
}
