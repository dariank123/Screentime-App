import Foundation
import Combine

@MainActor
final class FocusViewModel: ObservableObject {
    @Published var selectedMinutes: Int = 25
    @Published var remainingSeconds: Int = 0
    @Published var isRunning: Bool = false
    @Published var didComplete: Bool = false

    let presetMinutes: [Int] = [5, 15, 25, 45, 60]

    private var timerCancellable: AnyCancellable?
    private var totalSeconds: Int = 0

    var progress: Double {
        guard totalSeconds > 0 else { return 0 }
        return 1.0 - (Double(remainingSeconds) / Double(totalSeconds))
    }

    var timeString: String {
        let mins = remainingSeconds / 60
        let secs = remainingSeconds % 60
        return String(format: "%02d:%02d", mins, secs)
    }

    func start() {
        totalSeconds = selectedMinutes * 60
        remainingSeconds = totalSeconds
        isRunning = true
        didComplete = false
        timerCancellable = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self else { return }
                if self.remainingSeconds > 0 {
                    self.remainingSeconds -= 1
                } else {
                    self.finish()
                }
            }
    }

    func stop() {
        timerCancellable?.cancel()
        timerCancellable = nil
        isRunning = false
        remainingSeconds = 0
    }

    private func finish() {
        stop()
        didComplete = true
    }
}
