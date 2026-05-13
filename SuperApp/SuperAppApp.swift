import SwiftUI

@main
struct SuperAppApp: App {
    @StateObject var session = SessionStore()

    var body: some Scene {
        WindowGroup {
            if session.isLoggedIn {
                MainTabView()
                    .environmentObject(session)
            } else {
                LoginView()
                    .environmentObject(session)
            }
        }
    }
}
