import Foundation

final class PersistenceService {
    static let shared = PersistenceService()

    private let defaults = UserDefaults.standard
    private let settingsKey = "screentime.userSettings"
    private let brainKey = "screentime.brainHealth"

    func loadSettings() -> UserSettings {
        guard let data = defaults.data(forKey: settingsKey),
              let decoded = try? JSONDecoder().decode(UserSettings.self, from: data) else {
            return .default
        }
        return decoded
    }

    func saveSettings(_ settings: UserSettings) {
        if let data = try? JSONEncoder().encode(settings) {
            defaults.set(data, forKey: settingsKey)
        }
    }

    func loadBrainHealth() -> BrainHealth {
        guard let data = defaults.data(forKey: brainKey),
              let decoded = try? JSONDecoder().decode(BrainHealth.self, from: data) else {
            return .default
        }
        return decoded
    }

    func saveBrainHealth(_ brain: BrainHealth) {
        if let data = try? JSONEncoder().encode(brain) {
            defaults.set(data, forKey: brainKey)
        }
    }
}
