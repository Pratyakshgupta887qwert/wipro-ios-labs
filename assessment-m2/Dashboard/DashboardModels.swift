import Foundation

struct UserProfile: Sendable {
    let name: String
    let email: String
}

struct AppNotification: Identifiable, Sendable {
    let id: Int
    let message: String
}

struct DashboardData: Sendable {
    let profile: UserProfile
    let notifications: [AppNotification]
}

enum DashboardState {
    case idle
    case loading
    case success(DashboardData)
    case error(String)
    case cancelled
}

enum FetchMode: Sendable {
    case success
    case empty
    case failure
}
