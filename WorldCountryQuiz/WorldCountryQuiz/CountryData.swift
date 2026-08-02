import Foundation

enum CountryData {
    static let all: [Country] = [
        // アジア
        Country(nameJa: "日本", nameEn: "Japan", capitalJa: "東京", flag: "🇯🇵", continent: .asia, localName: "日本", capitalLocalName: "東京", localeCode: "ja-JP"),
        Country(nameJa: "中国", nameEn: "China", capitalJa: "北京", flag: "🇨🇳", continent: .asia, localName: "中国", capitalLocalName: "北京", localeCode: "zh-CN"),
        Country(nameJa: "韓国", nameEn: "South Korea", capitalJa: "ソウル", flag: "🇰🇷", continent: .asia, localName: "대한민국", capitalLocalName: "서울", localeCode: "ko-KR"),
        Country(nameJa: "インド", nameEn: "India", capitalJa: "ニューデリー", flag: "🇮🇳", continent: .asia, localName: "भारत", capitalLocalName: "नई दिल्ली", localeCode: "hi-IN"),
        Country(nameJa: "タイ", nameEn: "Thailand", capitalJa: "バンコク", flag: "🇹🇭", continent: .asia, localName: "ประเทศไทย", capitalLocalName: "กรุงเทพมหานคร", localeCode: "th-TH"),
        Country(nameJa: "ベトナム", nameEn: "Vietnam", capitalJa: "ハノイ", flag: "🇻🇳", continent: .asia, localName: "Việt Nam", capitalLocalName: "Hà Nội", localeCode: "vi-VN"),
        Country(nameJa: "インドネシア", nameEn: "Indonesia", capitalJa: "ジャカルタ", flag: "🇮🇩", continent: .asia, localName: "Indonesia", capitalLocalName: "Jakarta", localeCode: "id-ID"),
        Country(nameJa: "フィリピン", nameEn: "Philippines", capitalJa: "マニラ", flag: "🇵🇭", continent: .asia, localName: "Pilipinas", capitalLocalName: "Maynila", localeCode: "fil-PH"),
        Country(nameJa: "マレーシア", nameEn: "Malaysia", capitalJa: "クアラルンプール", flag: "🇲🇾", continent: .asia, localName: "Malaysia", capitalLocalName: "Kuala Lumpur", localeCode: "ms-MY"),
        Country(nameJa: "シンガポール", nameEn: "Singapore", capitalJa: "シンガポール", flag: "🇸🇬", continent: .asia, localName: "Singapore", capitalLocalName: "Singapore", localeCode: "en-SG"),
        Country(nameJa: "サウジアラビア", nameEn: "Saudi Arabia", capitalJa: "リヤド", flag: "🇸🇦", continent: .asia, localName: "المملكة العربية السعودية", capitalLocalName: "الرياض", localeCode: "ar-SA"),
        Country(nameJa: "トルコ", nameEn: "Turkey", capitalJa: "アンカラ", flag: "🇹🇷", continent: .asia, localName: "Türkiye", capitalLocalName: "Ankara", localeCode: "tr-TR"),
        Country(nameJa: "イスラエル", nameEn: "Israel", capitalJa: "エルサレム", flag: "🇮🇱", continent: .asia, localName: "ישראל", capitalLocalName: "ירושלים", localeCode: "he-IL"),
        Country(nameJa: "モンゴル", nameEn: "Mongolia", capitalJa: "ウランバートル", flag: "🇲🇳", continent: .asia, localName: "Монгол улс", capitalLocalName: "Улаанбаатар", localeCode: "mn-MN"),
        Country(nameJa: "ネパール", nameEn: "Nepal", capitalJa: "カトマンズ", flag: "🇳🇵", continent: .asia, localName: "नेपाल", capitalLocalName: "काठमाडौं", localeCode: "ne-NP"),

        // ヨーロッパ
        Country(nameJa: "イギリス", nameEn: "United Kingdom", capitalJa: "ロンドン", flag: "🇬🇧", continent: .europe, localName: "United Kingdom", capitalLocalName: "London", localeCode: "en-GB"),
        Country(nameJa: "フランス", nameEn: "France", capitalJa: "パリ", flag: "🇫🇷", continent: .europe, localName: "France", capitalLocalName: "Paris", localeCode: "fr-FR"),
        Country(nameJa: "ドイツ", nameEn: "Germany", capitalJa: "ベルリン", flag: "🇩🇪", continent: .europe, localName: "Deutschland", capitalLocalName: "Berlin", localeCode: "de-DE"),
        Country(nameJa: "イタリア", nameEn: "Italy", capitalJa: "ローマ", flag: "🇮🇹", continent: .europe, localName: "Italia", capitalLocalName: "Roma", localeCode: "it-IT"),
        Country(nameJa: "スペイン", nameEn: "Spain", capitalJa: "マドリード", flag: "🇪🇸", continent: .europe, localName: "España", capitalLocalName: "Madrid", localeCode: "es-ES"),
        Country(nameJa: "ポルトガル", nameEn: "Portugal", capitalJa: "リスボン", flag: "🇵🇹", continent: .europe, localName: "Portugal", capitalLocalName: "Lisboa", localeCode: "pt-PT"),
        Country(nameJa: "オランダ", nameEn: "Netherlands", capitalJa: "アムステルダム", flag: "🇳🇱", continent: .europe, localName: "Nederland", capitalLocalName: "Amsterdam", localeCode: "nl-NL"),
        Country(nameJa: "スイス", nameEn: "Switzerland", capitalJa: "ベルン", flag: "🇨🇭", continent: .europe, localName: "Schweiz", capitalLocalName: "Bern", localeCode: "de-CH"),
        Country(nameJa: "スウェーデン", nameEn: "Sweden", capitalJa: "ストックホルム", flag: "🇸🇪", continent: .europe, localName: "Sverige", capitalLocalName: "Stockholm", localeCode: "sv-SE"),
        Country(nameJa: "ノルウェー", nameEn: "Norway", capitalJa: "オスロ", flag: "🇳🇴", continent: .europe, localName: "Norge", capitalLocalName: "Oslo", localeCode: "nb-NO"),
        Country(nameJa: "フィンランド", nameEn: "Finland", capitalJa: "ヘルシンキ", flag: "🇫🇮", continent: .europe, localName: "Suomi", capitalLocalName: "Helsinki", localeCode: "fi-FI"),
        Country(nameJa: "ギリシャ", nameEn: "Greece", capitalJa: "アテネ", flag: "🇬🇷", continent: .europe, localName: "Ελλάδα", capitalLocalName: "Αθήνα", localeCode: "el-GR"),
        Country(nameJa: "ロシア", nameEn: "Russia", capitalJa: "モスクワ", flag: "🇷🇺", continent: .europe, localName: "Россия", capitalLocalName: "Москва", localeCode: "ru-RU"),
        Country(nameJa: "オーストリア", nameEn: "Austria", capitalJa: "ウィーン", flag: "🇦🇹", continent: .europe, localName: "Österreich", capitalLocalName: "Wien", localeCode: "de-AT"),
        Country(nameJa: "アイルランド", nameEn: "Ireland", capitalJa: "ダブリン", flag: "🇮🇪", continent: .europe, localName: "Éire", capitalLocalName: "Baile Átha Cliath", localeCode: "ga-IE"),

        // アフリカ
        Country(nameJa: "エジプト", nameEn: "Egypt", capitalJa: "カイロ", flag: "🇪🇬", continent: .africa, localName: "مصر", capitalLocalName: "القاهرة", localeCode: "ar-EG"),
        Country(nameJa: "南アフリカ", nameEn: "South Africa", capitalJa: "プレトリア", flag: "🇿🇦", continent: .africa, localName: "South Africa", capitalLocalName: "Pretoria", localeCode: "en-ZA"),
        Country(nameJa: "ケニア", nameEn: "Kenya", capitalJa: "ナイロビ", flag: "🇰🇪", continent: .africa, localName: "Kenya", capitalLocalName: "Nairobi", localeCode: "sw-KE"),
        Country(nameJa: "ナイジェリア", nameEn: "Nigeria", capitalJa: "アブジャ", flag: "🇳🇬", continent: .africa, localName: "Nigeria", capitalLocalName: "Abuja", localeCode: "en-NG"),
        Country(nameJa: "モロッコ", nameEn: "Morocco", capitalJa: "ラバト", flag: "🇲🇦", continent: .africa, localName: "المغرب", capitalLocalName: "الرباط", localeCode: "ar-MA"),
        Country(nameJa: "エチオピア", nameEn: "Ethiopia", capitalJa: "アディスアベバ", flag: "🇪🇹", continent: .africa, localName: "ኢትዮጵያ", capitalLocalName: "አዲስ አበባ", localeCode: "am-ET"),
        Country(nameJa: "ガーナ", nameEn: "Ghana", capitalJa: "アクラ", flag: "🇬🇭", continent: .africa, localName: "Ghana", capitalLocalName: "Accra", localeCode: "en-GH"),
        Country(nameJa: "タンザニア", nameEn: "Tanzania", capitalJa: "ドドマ", flag: "🇹🇿", continent: .africa, localName: "Tanzania", capitalLocalName: "Dodoma", localeCode: "sw-TZ"),

        // 北アメリカ
        Country(nameJa: "アメリカ合衆国", nameEn: "United States", capitalJa: "ワシントンD.C.", flag: "🇺🇸", continent: .northAmerica, localName: "United States", capitalLocalName: "Washington, D.C.", localeCode: "en-US"),
        Country(nameJa: "カナダ", nameEn: "Canada", capitalJa: "オタワ", flag: "🇨🇦", continent: .northAmerica, localName: "Canada", capitalLocalName: "Ottawa", localeCode: "en-CA"),
        Country(nameJa: "メキシコ", nameEn: "Mexico", capitalJa: "メキシコシティ", flag: "🇲🇽", continent: .northAmerica, localName: "México", capitalLocalName: "Ciudad de México", localeCode: "es-MX"),
        Country(nameJa: "キューバ", nameEn: "Cuba", capitalJa: "ハバナ", flag: "🇨🇺", continent: .northAmerica, localName: "Cuba", capitalLocalName: "La Habana", localeCode: "es-ES"),
        Country(nameJa: "ジャマイカ", nameEn: "Jamaica", capitalJa: "キングストン", flag: "🇯🇲", continent: .northAmerica, localName: "Jamaica", capitalLocalName: "Kingston", localeCode: "en-US"),

        // 南アメリカ
        Country(nameJa: "ブラジル", nameEn: "Brazil", capitalJa: "ブラジリア", flag: "🇧🇷", continent: .southAmerica, localName: "Brasil", capitalLocalName: "Brasília", localeCode: "pt-BR"),
        Country(nameJa: "アルゼンチン", nameEn: "Argentina", capitalJa: "ブエノスアイレス", flag: "🇦🇷", continent: .southAmerica, localName: "Argentina", capitalLocalName: "Buenos Aires", localeCode: "es-AR"),
        Country(nameJa: "チリ", nameEn: "Chile", capitalJa: "サンティアゴ", flag: "🇨🇱", continent: .southAmerica, localName: "Chile", capitalLocalName: "Santiago", localeCode: "es-CL"),
        Country(nameJa: "ペルー", nameEn: "Peru", capitalJa: "リマ", flag: "🇵🇪", continent: .southAmerica, localName: "Perú", capitalLocalName: "Lima", localeCode: "es-ES"),
        Country(nameJa: "コロンビア", nameEn: "Colombia", capitalJa: "ボゴタ", flag: "🇨🇴", continent: .southAmerica, localName: "Colombia", capitalLocalName: "Bogotá", localeCode: "es-ES"),
        Country(nameJa: "ベネズエラ", nameEn: "Venezuela", capitalJa: "カラカス", flag: "🇻🇪", continent: .southAmerica, localName: "Venezuela", capitalLocalName: "Caracas", localeCode: "es-ES"),

        // オセアニア
        Country(nameJa: "オーストラリア", nameEn: "Australia", capitalJa: "キャンベラ", flag: "🇦🇺", continent: .oceania, localName: "Australia", capitalLocalName: "Canberra", localeCode: "en-AU"),
        Country(nameJa: "ニュージーランド", nameEn: "New Zealand", capitalJa: "ウェリントン", flag: "🇳🇿", continent: .oceania, localName: "New Zealand", capitalLocalName: "Wellington", localeCode: "en-NZ"),
        Country(nameJa: "フィジー", nameEn: "Fiji", capitalJa: "スバ", flag: "🇫🇯", continent: .oceania, localName: "Fiji", capitalLocalName: "Suva", localeCode: "en-AU"),
        Country(nameJa: "パプアニューギニア", nameEn: "Papua New Guinea", capitalJa: "ポートモレスビー", flag: "🇵🇬", continent: .oceania, localName: "Papua New Guinea", capitalLocalName: "Port Moresby", localeCode: "en-AU"),
    ]
}
