import AVFoundation

/// 正解した国名・首都名を現地語の発音で読み上げる
final class SpeechService {
    static let shared = SpeechService()

    private let synthesizer = AVSpeechSynthesizer()

    private init() {}

    func speakLocalName(of country: Country) {
        speak(country.localName, localeCode: country.localeCode)
    }

    func speakLocalCapitalName(of country: Country) {
        speak(country.capitalLocalName, localeCode: country.localeCode)
    }

    private func speak(_ text: String, localeCode: String) {
        synthesizer.stopSpeaking(at: .immediate)
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = Self.resolveVoice(for: localeCode)
        utterance.rate = AVSpeechUtteranceDefaultSpeechRate * 0.9
        synthesizer.speak(utterance)
    }

    /// 指定言語コードの音声がなければ同じ言語系統、それも無ければ英語にフォールバックする
    private static func resolveVoice(for localeCode: String) -> AVSpeechSynthesisVoice? {
        if let exact = AVSpeechSynthesisVoice(language: localeCode) {
            return exact
        }
        let language = localeCode.split(separator: "-").first.map(String.init) ?? localeCode
        if let sameLanguage = AVSpeechSynthesisVoice.speechVoices().first(where: { $0.language.hasPrefix(language) }) {
            return sameLanguage
        }
        return AVSpeechSynthesisVoice(language: "en-US")
    }
}
