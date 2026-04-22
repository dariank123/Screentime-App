import Foundation

struct BrainHealth: Codable, Equatable {
    var score: Int
    var streakDays: Int
    var lastUpdated: Date

    static let `default` = BrainHealth(score: 80, streakDays: 0, lastUpdated: Date())

    var label: String {
        switch score {
        case 80...: return "Sharp"
        case 60..<80: return "Good"
        case 40..<60: return "Foggy"
        case 20..<40: return "Drained"
        default: return "Fried"
        }
    }

    mutating func applyUsagePenalty(totalMinutes: Int, dailyLimit: Int) {
        let overage = max(0, totalMinutes - dailyLimit)
        let penalty = Int(Double(totalMinutes) * 0.15) + overage
        score = max(0, score - penalty)
        lastUpdated = Date()
    }

    mutating func applyFocusBoost(minutes: Int) {
        let boost = max(1, minutes / 5)
        score = min(100, score + boost)
        lastUpdated = Date()
    }

    mutating func incrementStreak() {
        streakDays += 1
    }

    mutating func resetStreak() {
        streakDays = 0
    }
}
