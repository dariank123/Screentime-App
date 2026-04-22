import Foundation

struct TrackedApp: Identifiable, Hashable, Codable {
    let id: String
    let name: String
    let systemIconName: String
    let colorHex: String
}

struct AppUsage: Identifiable, Codable {
    var id: String { appID }
    let appID: String
    var minutesToday: Int
    var date: Date

    static func mock(appID: String, minutes: Int) -> AppUsage {
        AppUsage(appID: appID, minutesToday: minutes, date: Date())
    }
}
