import SwiftUI

struct AppSelectionView: View {
    @EnvironmentObject private var appState: AppState
    private let apps = MockDataService.shared.availableApps

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text("Pick the apps you want to limit. We'll track usage and nudge you when you go over.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }

                Section("Distracting Apps") {
                    ForEach(apps) { app in
                        AppToggleRow(
                            app: app,
                            isSelected: appState.settings.selectedAppIDs.contains(app.id)
                        ) {
                            appState.toggleApp(app)
                        }
                    }
                }
            }
            .navigationTitle("Select Apps")
        }
    }
}

private struct AppToggleRow: View {
    let app: TrackedApp
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 14) {
                Image(systemName: app.systemIconName)
                    .frame(width: 34, height: 34)
                    .background(Color.accentColor.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                Text(app.name)
                    .foregroundStyle(.primary)
                Spacer()
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(isSelected ? Color.accentColor : Color.secondary)
                    .font(.title3)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    AppSelectionView().environmentObject(AppState())
}
