import SwiftUI

struct GameStatsPanel: View {
    let instruction: String
    let score: Int
    let time: TimeInterval
    let accuracy: Double
    let feedbackMessage: String?
    let feedbackIsCorrect: Bool?

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            VStack(alignment: .leading, spacing: 10) {
                Text("Current Goal")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.secondary)

                Text(instruction)
                    .font(.headline.weight(.bold))
                    .lineLimit(3)
                    .minimumScaleFactor(0.75)
            }

            Divider()

            VStack(spacing: 12) {
                GameMetricRow(label: "Score", value: "\(score)", systemImage: "star.fill")
                GameMetricRow(label: "Time", value: "\(Int(time))s", systemImage: "timer")
                GameMetricRow(label: "Accuracy", value: "\(Int(accuracy * 100))%", systemImage: "scope")
            }

            if let feedbackMessage {
                Divider()

                Text(feedbackMessage)
                    .font(.title3.weight(.bold))
                    .foregroundStyle(feedbackIsCorrect == true ? .green : .red)
                    .transition(.opacity.combined(with: .scale))
            }

            Spacer()

            Text("Look at the correct sphere and select it with a tap or pinch.")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .lineSpacing(3)
        }
        .padding(22)
        .frame(width: 250, height: 560, alignment: .topLeading)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 28))
        .overlay {
            RoundedRectangle(cornerRadius: 28)
                .stroke(.white.opacity(0.16), lineWidth: 1)
        }
        .animation(.easeOut(duration: 0.15), value: feedbackMessage)
    }
}

private struct GameMetricRow: View {
    let label: String
    let value: String
    let systemImage: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: systemImage)
                .font(.headline)
                .frame(width: 28)

            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(value)
                    .font(.headline.weight(.bold))
            }

            Spacer()
        }
        .padding(12)
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
