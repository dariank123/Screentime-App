# Screentime App (MVP)

SwiftUI iOS MVP that helps users reduce time on distracting apps.

## Features
- Onboarding flow
- Select tracked apps (mocked list)
- Daily limit configuration
- Focus mode timer
- Dashboard: brain health score, streak, today's usage
- Intervention screen when the daily limit is reached
- Local notifications (via `UNUserNotificationCenter`)

## Structure
```
ScreentimeApp/
  ScreentimeAppApp.swift      # app entry
  Models/
    UserSettings.swift
    AppUsage.swift
    BrainHealth.swift
  ViewModels/
    AppState.swift
    FocusViewModel.swift
  Views/
    RootView.swift
    OnboardingView.swift
    DashboardView.swift
    AppSelectionView.swift
    FocusView.swift
    SettingsView.swift
    InterventionView.swift
  Services/
    MockDataService.swift
    PersistenceService.swift
    NotificationService.swift
  Assets.xcassets
  Preview Content/
```

## Running
1. Open `ScreentimeApp.xcodeproj` in Xcode 15+
2. Choose an iOS 17 simulator
3. Build & run

## Notes
- Screen Time / DeviceActivity / FamilyControls integration is intentionally left as mock data; swap `MockDataService` for a real implementation later.
