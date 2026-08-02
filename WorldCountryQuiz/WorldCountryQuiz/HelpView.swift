import SwiftUI

struct HelpView: View {
    private struct Step: Identifiable {
        let title: String
        let body: String
        var id: String { title }
    }

    private let studySteps = [
        Step(title: "一覧を見る", body: "大陸ごとに分類された国を一覧表示します。国旗と首都が一目でわかります。"),
        Step(title: "検索する", body: "上部の検索バーに国名や首都名を入力すると、該当する国だけに絞り込めます。"),
        Step(title: "詳細を見る", body: "国をタップすると、国旗・国名(日本語/英語)・首都・大陸の詳細画面が開きます。"),
    ]

    private let quizSteps = [
        Step(title: "モードを選ぶ", body: "「国旗 → 国名」「国名 → 首都」「国旗 → 首都」の3モードから選べます。"),
        Step(title: "4択に答える", body: "表示された国旗(または国名)を見て、4つの選択肢から答えを1つタップします。"),
        Step(title: "正誤を確認する", body: "正解は緑色、不正解は赤色でハイライトされます。正解時には効果音とともに、その国名が現地の言葉で発音されます。不正解のときはブザー音が鳴ります。"),
        Step(title: "結果を見る", body: "10問終えるとスコアと自己ベストが表示されます。「もう一度挑戦」で同じモードを再プレイ、「モード選択に戻る」で別のモードを選べます。"),
    ]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text("世界の国名クイズは、世界の国を楽しく覚えられる学習アプリです。")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Section("学習タブ") {
                    ForEach(studySteps) { step in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(step.title).font(.subheadline.bold())
                            Text(step.body).font(.caption).foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 2)
                    }
                }

                Section("クイズタブ") {
                    ForEach(quizSteps) { step in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(step.title).font(.subheadline.bold())
                            Text(step.body).font(.caption).foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 2)
                    }
                }
            }
            .navigationTitle("使い方")
        }
    }
}

#Preview {
    HelpView()
}
