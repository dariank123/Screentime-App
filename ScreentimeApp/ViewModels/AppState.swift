import Foundation
import Combine

@MainActor
final class AppState: ObservableObject {
    @Published var settings: UserSettings
    @Published var brainHealth: BrainHealth
    @Published var todaysUsage: [AppUsage] = []
    @Published var showIntervention: Bool = false
    @Published var interventionAppID: String? = nil

    private let persistence = PersistenceService.shared
    private let mock = MockDataService.shared

    init() {
        self.settings = PersistenceService.shared.loadSettings()
        self.brainHealth = PersistenceService.shared.loadBrainHealth()
        refreshUsage()
    }

    // MARK: - Settings

    func completeOnboarding() {
        settings.hasCompletedOnboarding = true
        persistence.saveSettings(settings)
    }

    func toggleApp(_ app: TrackedApp) {
        if settings.selectedAppIDs.contains(app.id) {
            settings.selectedAppIDs.remove(app.id)
        } else {
            settings.selectedAppIDs.insert(app.id)
        }
        persistence.saveSettings(settings)
        refreshUsage()
    }

    func setDailyLimit(_ minutes: Int) {
        settings.dailyLimitMinutes = max(5, minutes)
        persistence.saveSettings(settings)
        evaluateLimit()
    }

    func setNotifications(_ enabled: Bool) {
        settings.notificationsEnabled = enabled
        persistence.saveSettings(settings)
    }

    // MARK: - Usage

    func refreshUsage() {
        // Hook: replace with real Screen Time data query.
        todaysUsage = mock.todaysUsage(for: settings.selectedAppIDs)
        evaluateLimit()
        recomputeBrainHealth()
    }

    var totalMinutesToday: Int {
        todaysUsage.reduce(0) { $0 + $1.minutesToday }
    }

    var usageRatio: Double {
        guard settings.dailyLimitMinutes > 0 else { return 0 }
        return min(1.0, Double(totalMinutesToday) / Double(settings.dailyLimitMinutes))
    }

    func trackedApps() -> [TrackedApp] {
        settings.selectedAppIDs.compactMap { mock.app(for: $0) }
            .sorted { $0.name < $1.name }
    }

    // MARK: - Intervention

    private func evaluateLimit() {
        if totalMinutesToday >= settings.dailyLimitMinutes && settings.dailyLimitMinutes > 0 {
            if let worst = todaysUsage.max(by: { $0.minutesToday < $1.minutesToday }) {
                interventionAppID = worst.appID
            }
            showIntervention = true
        }
    }

    func dismissIntervention() {
        showIntervention = false
    }

    // MARK: - Brain Health

    private func recomputeBrainHealth() {
        // Reset each day from persisted baseline then apply today's penalty.
        var base = persistence.loadBrainHealth()
        base.applyUsagePenalty(totalMinutes: totalMinutesToday,
                               dailyLimit: settings.dailyLimitMinutes)
        brainHealth = base
    }

    func applyFocusReward(minutes: Int) {
        var updated = brainHealth
        updated.applyFocusBoost(minutes: minutes)
        updated.incrementStreak()
        brainHealth = updated
        persistence.saveBrainHealth(updated)
    }
}
