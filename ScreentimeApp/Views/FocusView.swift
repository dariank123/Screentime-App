import SwiftUI

struct FocusView: View {
    @EnvironmentObject private var appState: AppState
    @EnvironmentObject private var notifications: NotificationService
    @StateObject private var vm = FocusViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 28) {
                Spacer(minLength: 16)

                ZStack {
                    Circle()
                        .stroke(Color(.systemGray5), lineWidth: 16)
                    Circle()
                        .trim(from: 0, to: vm.isRunning ? vm.progress : 0)
                        .stroke(Color.accentColor, style: StrokeStyle(lineWidth: 16, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                        .animation(.linear(duration: 1), value: vm.progress)

                    VStack(spacing: 4) {
                        Text(vm.isRunning ? vm.timeString : "\(vm.selectedMinutes):00")
                            .font(.system(size: 54, weight: .bold, design: .rounded))
                            .monospacedDigit()
                        Text(vm.isRunning ? "Stay focused" : "Tap start when ready")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .frame(width: 260, height: 260)

                if !vm.isRunning {
                    HStack(spacing: 10) {
                        ForEach(vm.presetMinutes, id: \.self) { mins in
                            Button("\(mins)m") {
                                vm.selectedMinutes = mins
                            }
                            .buttonStyle(.bordered)
                            .tint(vm.selectedMinutes == mins ? .accentColor : .gray)
                        }
                    }
                }

                Button(action: toggle) {
                    Text(vm.isRunning ? "Stop" : "Start Focus")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(vm.isRunning ? Color.red : Color.accentColor)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .padding(.horizontal)

                Spacer()
            }
            .padding()
            .navigationTitle("Focus")
            .onChange(of: vm.didComplete) { _, completed in
                if completed {
                    appState.applyFocusReward(minutes: vm.selectedMinutes)
                }
            }
        }
    }

    private func toggle() {
        if vm.isRunning {
            vm.stop()
        } else {
            vm.start()
            if appState.settings.notificationsEnabled {
                notifications.scheduleFocusComplete(in: TimeInterval(vm.selectedMinutes * 60))
            }
        }
    }
}

#Preview {
    FocusView()
        .environmentObject(AppState())
        .environmentObject(NotificationService())
}
