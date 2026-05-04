import SwiftUI

struct OnboardingView: View {
    let onContinue: () -> Void

    var body: some View {
        ZStack {
            OnboardingBackground()

            HStack(spacing: 44) {
                onboardingTextPanel

                onboardingVisualPanel
            }
            .padding(48)
        }
    }

    private var onboardingTextPanel: some View {
        VStack(alignment: .leading, spacing: 26) {
            VStack(alignment: .leading, spacing: 12) {
                Text("Welcome to")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.secondary)

                Text("NeuroPlay")
                    .font(.system(size: 58, weight: .bold, design: .rounded))

                Text("A spatial focus game designed for clarity, comfort, and accessibility on Apple Vision Pro.")
                    .font(.title3)
                    .foregroundStyle(.secondary)
                    .lineSpacing(4)
                    .frame(maxWidth: 520, alignment: .leading)
            }

            VStack(spacing: 14) {
                OnboardingStepCard(
                    number: "01",
                    icon: "eye",
                    title: "Look",
                    description: "Read the instruction and find the correct sphere in the spatial field."
                )

                OnboardingStepCard(
                    number: "02",
                    icon: "hand.tap",
                    title: "Select",
                    description: "Use a natural pinch or tap gesture to choose the sphere."
                )

                OnboardingStepCard(
                    number: "03",
                    icon: "chart.line.uptrend.xyaxis",
                    title: "Improve",
                    description: "NeuroPlay adapts the challenge as your focus improves."
                )
            }

            Button {
                onContinue()
            } label: {
                Label("Continue", systemImage: "arrow.right.circle.fill")
                    .font(.title3.weight(.semibold))
                    .frame(width: 240)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding(.top, 6)
        }
        .padding(36)
        .frame(width: 620, alignment: .leading)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 34))
        .overlay {
            RoundedRectangle(cornerRadius: 34)
                .stroke(.white.opacity(0.18), lineWidth: 1)
        }
    }

    private var onboardingVisualPanel: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 34)
                .fill(.ultraThinMaterial)
                .overlay {
                    RoundedRectangle(cornerRadius: 34)
                        .stroke(.white.opacity(0.16), lineWidth: 1)
                }

            VStack(spacing: 30) {
                ZStack {
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [
                                    .cyan.opacity(0.85),
                                    .blue.opacity(0.22),
                                    .clear
                                ],
                                center: .center,
                                startRadius: 16,
                                endRadius: 170
                            )
                        )
                        .frame(width: 320, height: 320)
                        .blur(radius: 14)

                    Circle()
                        .stroke(.white.opacity(0.28), lineWidth: 2)
                        .frame(width: 250, height: 250)

                    Circle()
                        .stroke(.cyan.opacity(0.34), lineWidth: 3)
                        .frame(width: 205, height: 205)
                        .blur(radius: 0.5)

                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [
                                    .white.opacity(0.95),
                                    .cyan.opacity(0.88),
                                    .blue.opacity(0.72),
                                    .indigo.opacity(0.68)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 150, height: 150)
                        .overlay(alignment: .topLeading) {
                            Circle()
                                .fill(.white.opacity(0.75))
                                .frame(width: 44, height: 44)
                                .offset(x: 30, y: 26)
                                .blur(radius: 2)
                        }
                        .shadow(color: .cyan.opacity(0.5), radius: 32)

                    MiniSphere(color: .red)
                        .offset(x: -122, y: -72)

                    MiniSphere(color: .yellow)
                        .offset(x: 118, y: -40)

                    MiniSphere(color: .green)
                        .offset(x: 92, y: 112)
                }

                VStack(spacing: 10) {
                    Text("Focus Mode")
                        .font(.title2.weight(.bold))

                    Text("Select the correct sphere before time runs out.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: 320)
                }

                HStack(spacing: 10) {
                    OnboardingBadge(text: "60s")
                    OnboardingBadge(text: "Adaptive")
                    OnboardingBadge(text: "Accessible")
                }
            }
            .padding(34)
        }
        .frame(width: 410, height: 560)
    }
}

private struct OnboardingStepCard: View {
    let number: String
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(spacing: 16) {
            Text(number)
                .font(.caption.weight(.bold))
                .foregroundStyle(.secondary)
                .frame(width: 38)

            Image(systemName: icon)
                .font(.title3.weight(.semibold))
                .frame(width: 34)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline.weight(.bold))

                Text(description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }

            Spacer()
        }
        .padding(16)
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .stroke(.white.opacity(0.12), lineWidth: 1)
        }
    }
}

private struct MiniSphere: View {
    let color: Color

    var body: some View {
        Circle()
            .fill(
                LinearGradient(
                    colors: [
                        .white.opacity(0.7),
                        color.opacity(0.92),
                        color.opacity(0.65)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(width: 46, height: 46)
            .shadow(color: color.opacity(0.35), radius: 14)
    }
}

private struct OnboardingBadge: View {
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

private struct OnboardingBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    .cyan.opacity(0.14),
                    .blue.opacity(0.08),
                    .clear
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Circle()
                .fill(.cyan.opacity(0.16))
                .frame(width: 420, height: 420)
                .blur(radius: 90)
                .offset(x: -400, y: -230)

            Circle()
                .fill(.indigo.opacity(0.14))
                .frame(width: 440, height: 440)
                .blur(radius: 100)
                .offset(x: 420, y: 250)
        }
        .ignoresSafeArea()
    }
}
