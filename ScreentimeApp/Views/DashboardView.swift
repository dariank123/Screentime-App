import SwiftUI

struct DashboardView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    BrainHealthCard(brain: appState.brainHealth)
                    StreakAndUsageRow(
                        streak: appState.brainHealth.streakDays,
                        minutes: appState.totalMinutesToday,
                        limit: appState.settings.dailyLimitMinutes
                    )
                    UsageBreakdownCard(usage: appState.todaysUsage)
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground).ignoresSafeArea())
            .navigationTitle("Today")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        appState.refreshUsage()
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                }
            }
        }
    }
}

private struct BrainHealthCard: View {
    let brain: BrainHealth

    var body: some View {
        VStack(spacing: 14) {
            Text("Brain Health")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)

            ZStack {
                Circle()
                    .stroke(Color(.systemGray5), lineWidth: 14)
                Circle()
                    .trim(from: 0, to: CGFloat(brain.score) / 100)
                    .stroke(
                        AngularGradient(colors: [.red, .orange, .yellow, .green], center: .center),
                        style: StrokeStyle(lineWidth: 14, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90))
                    .animation(.easeInOut, value: brain.score)
                VStack {
                    Text("\(brain.score)")
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                    Text(brain.label)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .frame(width: 180, height: 180)
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}

private struct StreakAndUsageRow: View {
    let streak: Int
    let minutes: Int
    let limit: Int

    var body: some View {
        HStack(spacing: 14) {
            StatTile(icon: "flame.fill",
                     tint: .orange,
                     title: "Streak",
                     value: "\(streak) d")
            StatTile(icon: "hourglass",
                     tint: .blue,
                     title: "Today",
                     value: "\(minutes)/\(limit)m")
        }
    }
}

private struct StatTile: View {
    let icon: String
    let tint: Color
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Image(systemName: icon)
                .foregroundStyle(tint)
                .font(.title2)
            Text(value)
                .font(.title.bold())
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}

private struct UsageBreakdownCard: View {
    let usage: [AppUsage]
    private let service = MockDataService.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("App Usage")
                .font(.headline)

            if usage.isEmpty {
                Text("No tracked apps yet. Add some from the Apps tab.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .padding(.vertical, 8)
            } else {
                ForEach(usage.sorted(by: { $0.minutesToday > $1.minutesToday })) { entry in
                    if let app = service.app(for: entry.appID) {
                        UsageRow(app: app, minutes: entry.minutesToday)
                    }
                }
            }
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}

private struct UsageRow: View {
    let app: TrackedApp
    let minutes: Int

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: app.systemIconName)
                .frame(width: 32, height: 32)
                .background(Color.accentColor.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            VStack(alignment: .leading, spacing: 2) {
                Text(app.name).font(.subheadline.weight(.medium))
                ProgressView(value: min(1.0, Double(minutes) / 90.0))
                    .progressViewStyle(.linear)
            }
            Text("\(minutes)m")
                .font(.caption.monospacedDigit())
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    DashboardView()
        .environmentObject({
            let s = AppState()
            s.settings.selectedAppIDs = ["tiktok", "instagram", "youtube"]
            s.refreshUsage()
            return s
        }())
}
