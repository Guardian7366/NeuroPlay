import SwiftUI

struct ResultsView: View {
    let summary: SessionSummary
    let onReplay: () -> Void
    let onExit: () -> Void

    var body: some View {
        ZStack {
            ResultsBackground()

            HStack(spacing: 34) {
                mainResultsPanel
                performancePanel
            }
            .padding(.horizontal, 44)
            .padding(.vertical, 36)
        }
    }

    private var mainResultsPanel: some View {
        VStack(alignment: .leading, spacing: 22) {
            VStack(alignment: .leading, spacing: 10) {
                Text("Session Complete")
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(.secondary)

                Text(performanceTitle)
                    .font(.system(size: 48, weight: .bold, design: .rounded))
                    .lineLimit(2)
                    .minimumScaleFactor(0.75)

                Text(feedbackMessage)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .lineSpacing(4)
                    .frame(maxWidth: 560, alignment: .leading)
                    .lineLimit(3)
                    .minimumScaleFactor(0.86)
            }

            scoreHero

            HStack(spacing: 12) {
                ResultsBadge(text: "Focus Mode")
                ResultsBadge(text: summary.finalDifficulty.rawValue.capitalized)
                ResultsBadge(text: gradeLabel)
            }

            Spacer(minLength: 8)

            VStack(alignment: .leading, spacing: 14) {
                Button {
                    onReplay()
                } label: {
                    Label("Play Again", systemImage: "arrow.clockwise.circle.fill")
                        .font(.title3.weight(.semibold))
                        .frame(width: 270)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)

                Button {
                    onExit()
                } label: {
                    Label("Back to Home", systemImage: "house.fill")
                        .font(.title3.weight(.medium))
                        .frame(width: 270)
                }
                .buttonStyle(.bordered)
                .controlSize(.large)
            }
        }
        .padding(.horizontal, 42)
        .padding(.vertical, 36)
        .frame(width: 660, height: 600, alignment: .leading)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 38))
        .overlay {
            RoundedRectangle(cornerRadius: 38)
                .stroke(.white.opacity(0.18), lineWidth: 1)
        }
        .shadow(color: accentColor.opacity(0.18), radius: 28)
    }

    private var scoreHero: some View {
        HStack(spacing: 22) {
            ZStack {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                accentColor.opacity(0.50),
                                accentColor.opacity(0.16),
                                .clear
                            ],
                            center: .center,
                            startRadius: 8,
                            endRadius: 72
                        )
                    )
                    .frame(width: 132, height: 132)
                    .blur(radius: 4)

                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                .white.opacity(0.92),
                                accentColor.opacity(0.88),
                                accentColor.opacity(0.62)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 96, height: 96)
                    .overlay(alignment: .topLeading) {
                        Circle()
                            .fill(.white.opacity(0.72))
                            .frame(width: 26, height: 26)
                            .offset(x: 20, y: 18)
                            .blur(radius: 1.4)
                    }
                    .shadow(color: accentColor.opacity(0.42), radius: 22)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("Final Score")
                    .font(.headline)
                    .foregroundStyle(.secondary)

                Text("\(summary.score)")
                    .font(.system(size: 54, weight: .bold, design: .rounded))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)

                Text("Your focus session summary")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
            }

            Spacer()
        }
        .padding(20)
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 28))
        .overlay {
            RoundedRectangle(cornerRadius: 28)
                .stroke(accentColor.opacity(0.28), lineWidth: 1.2)
        }
    }

    private var performancePanel: some View {
        VStack(spacing: 18) {
            VStack(spacing: 8) {
                Text("Performance")
                    .font(.title2.weight(.bold))

                Text("Your session metrics")
                    .font(.body)
                    .foregroundStyle(.secondary)
            }

            VStack(spacing: 12) {
                ResultMetricCard(
                    icon: "scope",
                    title: "Accuracy",
                    value: formatPercentage(summary.accuracy),
                    subtitle: accuracySubtitle,
                    accentColor: accentColor
                )

                ResultMetricCard(
                    icon: "timer",
                    title: "Avg Reaction",
                    value: formatTime(summary.averageReactionTime),
                    subtitle: "Average time per selection",
                    accentColor: .cyan
                )

                ResultMetricCard(
                    icon: "bolt.fill",
                    title: "Max Combo",
                    value: "\(summary.maxCombo)",
                    subtitle: "Best correct streak",
                    accentColor: .yellow
                )
            }

            Spacer(minLength: 8)

            VStack(spacing: 8) {
                Text("Keep building focus")
                    .font(.headline.weight(.bold))

                Text("Replay the session to improve your accuracy and reaction rhythm.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(3)
                    .lineLimit(2)
                    .minimumScaleFactor(0.82)
            }
            .padding(.horizontal, 10)
            .padding(.bottom, 2)
        }
        .padding(.horizontal, 32)
        .padding(.vertical, 32)
        .frame(width: 460, height: 600)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 38))
        .overlay {
            RoundedRectangle(cornerRadius: 38)
                .stroke(.white.opacity(0.18), lineWidth: 1)
        }
        .shadow(color: .blue.opacity(0.12), radius: 24)
    }
}

private extension ResultsView {
    var performanceTitle: String {
        switch summary.accuracy {
        case 0.90...:
            return "Excellent Focus"
        case 0.75..<0.90:
            return "Strong Session"
        case 0.55..<0.75:
            return "Good Progress"
        default:
            return "Keep Practicing"
        }
    }

    var feedbackMessage: String {
        switch summary.accuracy {
        case 0.90...:
            return "Great work. You stayed accurate and consistent through the session."
        case 0.75..<0.90:
            return "Nice performance. Your focus is improving and your rhythm is getting stronger."
        case 0.55..<0.75:
            return "You completed the session and built useful practice. Try again to raise your accuracy."
        default:
            return "Every round helps train your attention. Replay when you're ready and keep improving."
        }
    }

    var accuracySubtitle: String {
        switch summary.accuracy {
        case 0.90...:
            return "Excellent precision"
        case 0.75..<0.90:
            return "Strong accuracy"
        case 0.55..<0.75:
            return "Room to improve"
        default:
            return "Keep practicing"
        }
    }

    var gradeLabel: String {
        switch summary.accuracy {
        case 0.90...:
            return "Grade A"
        case 0.75..<0.90:
            return "Grade B"
        case 0.55..<0.75:
            return "Grade C"
        default:
            return "Practice"
        }
    }

    var accentColor: Color {
        switch summary.accuracy {
        case 0.90...:
            return .green
        case 0.75..<0.90:
            return .cyan
        case 0.55..<0.75:
            return .yellow
        default:
            return .orange
        }
    }

    func formatPercentage(_ value: Double) -> String {
        "\(Int(value * 100))%"
    }

    func formatTime(_ value: TimeInterval) -> String {
        String(format: "%.2f s", value)
    }
}

private struct ResultMetricCard: View {
    let icon: String
    let title: String
    let value: String
    let subtitle: String
    let accentColor: Color

    var body: some View {
        HStack(spacing: 15) {
            ZStack {
                Circle()
                    .fill(accentColor.opacity(0.22))
                    .frame(width: 50, height: 50)

                Image(systemName: icon)
                    .font(.title3.weight(.bold))
                    .foregroundStyle(accentColor)
            }

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.secondary)

                Text(value)
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)

                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.82)
            }

            Spacer()
        }
        .padding(.horizontal, 17)
        .padding(.vertical, 14)
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay {
            RoundedRectangle(cornerRadius: 24)
                .stroke(accentColor.opacity(0.18), lineWidth: 1)
        }
    }
}

private struct ResultsBadge: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.subheadline.weight(.semibold))
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(.thinMaterial)
            .clipShape(Capsule())
            .overlay {
                Capsule()
                    .stroke(.white.opacity(0.16), lineWidth: 1)
            }
    }
}

private struct ResultsBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    .cyan.opacity(0.12),
                    .blue.opacity(0.08),
                    .clear
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Circle()
                .fill(.cyan.opacity(0.14))
                .frame(width: 420, height: 420)
                .blur(radius: 90)
                .offset(x: -430, y: -260)

            Circle()
                .fill(.green.opacity(0.10))
                .frame(width: 440, height: 440)
                .blur(radius: 95)
                .offset(x: 460, y: 260)

            Circle()
                .fill(.blue.opacity(0.10))
                .frame(width: 360, height: 360)
                .blur(radius: 85)
                .offset(x: 140, y: -300)
        }
        .ignoresSafeArea()
    }
}
