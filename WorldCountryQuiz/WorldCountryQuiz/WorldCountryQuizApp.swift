import SwiftUI

@main
struct WorldCountryQuizApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .task {
                    await AdsManager.requestTrackingAuthorizationIfNeeded()
                }
        }
    }
}
