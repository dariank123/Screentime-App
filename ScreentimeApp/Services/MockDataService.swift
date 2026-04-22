import Foundation

// Replace with real Screen Time / DeviceActivity API data later.
final class MockDataService {
    static let shared = MockDataService()

    let availableApps: [TrackedApp] = [
        TrackedApp(id: "tiktok", name: "TikTok", systemIconName: "music.note", colorHex: "#FE2C55"),
        TrackedApp(id: "instagram", name: "Instagram", systemIconName: "camera.fill", colorHex: "#E1306C"),
        TrackedApp(id: "youtube", name: "YouTube", systemIconName: "play.rectangle.fill", colorHex: "#FF0000"),
        TrackedApp(id: "twitter", name: "X / Twitter", systemIconName: "bird.fill", colorHex: "#1DA1F2"),
        TrackedApp(id: "reddit", name: "Reddit", systemIconName: "r.circle.fill", colorHex: "#FF4500"),
        TrackedApp(id: "snapchat", name: "Snapchat", systemIconName: "ghost", colorHex: "#FFFC00"),
        TrackedApp(id: "facebook", name: "Facebook", systemIconName: "f.circle.fill", colorHex: "#1877F2"),
        TrackedApp(id: "netflix", name: "Netflix", systemIconName: "play.tv.fill", colorHex: "#E50914")
    ]

    func app(for id: String) -> TrackedApp? {
        availableApps.first { $0.id == id }
    }

    // Returns mocked "today" usage. Swap for real Screen Time query later.
    func todaysUsage(for appIDs: Set<String>) -> [AppUsage] {
        let seed = Calendar.current.component(.day, from: Date())
        return appIDs.enumerated().map { index, appID in
            let minutes = ((seed &* 7) &+ index &* 13) % 75 + 5
            return AppUsage(appID: appID, minutesToday: minutes, date: Date())
        }
    }
}
