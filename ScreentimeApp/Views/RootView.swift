import SwiftUI

struct RootView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        Group {
            if appState.settings.hasCompletedOnboarding {
                MainTabView()
            } else {
                OnboardingView()
            }
        }
        .animation(.easeInOut, value: appState.settings.hasCompletedOnboarding)
    }
}

struct MainTabView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        TabView {
            DashboardView()
                .tabItem { Label("Dashboard", systemImage: "brain.head.profile") }

            FocusView()
                .tabItem { Label("Focus", systemImage: "timer") }

            AppSelectionView()
                .tabItem { Label("Apps", systemImage: "square.grid.2x2.fill") }

            SettingsView()
                .tabItem { Label("Settings", systemImage: "gearshape.fill") }
        }
        .fullScreenCover(isPresented: $appState.showIntervention) {
            InterventionView()
        }
    }
}

#Preview {
    RootView()
        .environmentObject(AppState())
        .environmentObject(NotificationService())
}
