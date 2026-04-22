import SwiftUI

struct InterventionView: View {
    @EnvironmentObject private var appState: AppState
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.red.opacity(0.9), .orange.opacity(0.9)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                Image(systemName: "hand.raised.fill")
                    .font(.system(size: 80, weight: .bold))
                    .foregroundStyle(.white)

                Text("Limit Reached")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                Text(message)
                    .font(.body)
                    .foregroundStyle(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)

                Spacer()

                VStack(spacing: 12) {
                    Button {
                        appState.dismissIntervention()
                        dismiss()
                    } label: {
                        Text("Start a Focus Session")
                            .font(.headline)
                            .foregroundColor(.red)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }

                    Button {
                        appState.dismissIntervention()
                        dismiss()
                    } label: {
                        Text("Dismiss")
                            .font(.subheadline.weight(.medium))
                            .foregroundColor(.white)
                            .padding(.vertical, 10)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 24)
            }
        }
    }

    private var message: String {
        if let id = appState.interventionAppID,
           let app = MockDataService.shared.app(for: id) {
            return "You've hit your daily limit. \(app.name) has had the most of your time today."
        }
        return "You've hit your daily limit. Take a breath and switch to focus mode."
    }
}

#Preview {
    InterventionView().environmentObject(AppState())
}
