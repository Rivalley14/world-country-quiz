import Foundation

enum Continent: String, CaseIterable, Identifiable {
    case asia = "アジア"
    case europe = "ヨーロッパ"
    case africa = "アフリカ"
    case northAmerica = "北アメリカ"
    case southAmerica = "南アメリカ"
    case oceania = "オセアニア"

    var id: String { rawValue }
}

struct Country: Identifiable, Hashable {
    let id = UUID()
    let nameJa: String
    let nameEn: String
    let capitalJa: String
    let flag: String
    let continent: Continent
    /// 現地の言語での国名表記(音声合成での発音に使用)
    let localName: String
    /// 現地の言語での首都名表記(音声合成での発音に使用)
    let capitalLocalName: String
    /// 現地語発音のためのBCP-47言語コード
    let localeCode: String
}
