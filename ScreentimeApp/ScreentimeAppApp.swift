import SwiftUI

@main
struct ScreentimeAppApp: App {
    @StateObject private var appState = AppState()
    @StateObject private var notificationService = NotificationService()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appState)
                .environmentObject(notificationService)
                .task {
                    await notificationService.requestAuthorization()
                }
        }
    }
}
