import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        NavigationStack {
            Form {
                Section("Daily Limit") {
                    Stepper(
                        value: Binding(
                            get: { appState.settings.dailyLimitMinutes },
                            set: { appState.setDailyLimit($0) }
                        ),
                        in: 5...240,
                        step: 5
                    ) {
                        HStack {
                            Image(systemName: "hourglass")
                                .foregroundStyle(Color.accentColor)
                            Text("\(appState.settings.dailyLimitMinutes) minutes")
                        }
                    }
                }

                Section("Notifications") {
                    Toggle(isOn: Binding(
                        get: { appState.settings.notificationsEnabled },
                        set: { appState.setNotifications($0) }
                    )) {
                        Label("Reminders & alerts", systemImage: "bell.fill")
                    }
                }

                Section("Tracked Apps") {
                    if appState.trackedApps().isEmpty {
                        Text("None selected yet.")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(appState.trackedApps()) { app in
                            HStack {
                                Image(systemName: app.systemIconName)
                                Text(app.name)
                            }
                        }
                    }
                }

                Section {
                    Button(role: .destructive) {
                        appState.settings.hasCompletedOnboarding = false
                        PersistenceService.shared.saveSettings(appState.settings)
                    } label: {
                        Label("Restart Onboarding", systemImage: "arrow.counterclockwise")
                    }
                }

                Section {
                    Text("Screen Time data is currently mocked. Real DeviceActivity / FamilyControls integration goes here.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView().environmentObject(AppState())
}
