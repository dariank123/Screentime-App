import Foundation
import UserNotifications

@MainActor
final class NotificationService: ObservableObject {
    @Published var isAuthorized = false

    func requestAuthorization() async {
        // Real notification permission; silently handles simulator / missing entitlements.
        do {
            let granted = try await UNUserNotificationCenter.current()
                .requestAuthorization(options: [.alert, .sound, .badge])
            isAuthorized = granted
        } catch {
            isAuthorized = false
        }
    }

    func scheduleLimitWarning(appName: String, in seconds: TimeInterval) {
        let content = UNMutableNotificationContent()
        content.title = "Time's almost up"
        content.body = "You're close to your \(appName) limit. Consider switching to Focus mode."
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: max(1, seconds), repeats: false)
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request, withCompletionHandler: nil)
    }

    func scheduleFocusComplete(in seconds: TimeInterval) {
        let content = UNMutableNotificationContent()
        content.title = "Focus session complete"
        content.body = "Nice work — your brain health just got a boost."
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: max(1, seconds), repeats: false)
        let request = UNNotificationRequest(identifier: "focus.complete", content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request, withCompletionHandler: nil)
    }

    func cancelAll() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }
}
