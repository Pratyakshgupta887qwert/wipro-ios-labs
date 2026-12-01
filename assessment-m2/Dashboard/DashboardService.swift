import Foundation

struct DashboardService: Sendable {

    func fetchProfile() async throws -> UserProfile {

        try await Task.sleep(for: .seconds(2))

        return UserProfile(
            name: "Pratyaksh",
            email: "student@example.com"
        )
    }

    func fetchNotifications(
        mode: FetchMode
    ) async throws -> [AppNotification] {

        try await Task.sleep(for: .seconds(2))

        switch mode {
        case .success:
            return [
                AppNotification(id: 1, message: "Assignment submitted"),
                AppNotification(id: 2, message: "New course available")
            ]

        case .empty:
            return []

        case .failure:
            throw NSError(
                domain: "NotificationError",
                code: 500,
                userInfo: [
                    NSLocalizedDescriptionKey: "Unable to fetch notifications"
                ]
            )
        }
    }

    func fetchDashboard(
        mode: FetchMode
    ) async throws -> DashboardData {

        // Both requests start independently.
        async let profile = fetchProfile()

        async let notifications = fetchNotifications(mode: mode)

        // Wait for both results.
        let result = try await (profile, notifications)

        return DashboardData(
            profile: result.0,
            notifications: result.1
        )
    }
}
