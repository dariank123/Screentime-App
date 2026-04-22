import Foundation

struct UserSettings: Codable, Equatable {
    var hasCompletedOnboarding: Bool
    var selectedAppIDs: Set<String>
    var dailyLimitMinutes: Int
    var notificationsEnabled: Bool

    static let `default` = UserSettings(
        hasCompletedOnboarding: false,
        selectedAppIDs: [],
        dailyLimitMinutes: 60,
        notificationsEnabled: true
    )
}
