import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            StudyListView()
                .tabItem {
                    Label("学習", systemImage: "book.fill")
                }
            QuizView()
                .tabItem {
                    Label("クイズ", systemImage: "questionmark.circle.fill")
                }
            HelpView()
                .tabItem {
                    Label("使い方", systemImage: "info.circle.fill")
                }
        }
    }
}

#Preview {
    ContentView()
}
