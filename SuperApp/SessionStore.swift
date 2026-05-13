import SwiftUI

// MARK: - Users
enum Users: String, CaseIterable {
    case admin
    case angel
    case alumno

    var password: String {
        switch self {
        case .admin:   return "1234"
        case .angel:   return "angel123"
        case .alumno:  return "tecmilenio"
        }
    }
}

// MARK: - Session
class SessionStore: ObservableObject {
    @Published var isLoggedIn: Bool = false
    @Published var currentUser: String = ""

    func login(user: String, pass: String) -> Bool {
        if let u = Users(rawValue: user.lowercased()), u.password == pass {
            currentUser = user
            isLoggedIn = true
            return true
        }
        return false
    }

    func logout() {
        isLoggedIn = false
        currentUser = ""
    }
}
