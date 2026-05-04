import SwiftUI

struct HomeView: View {
    let onStart: () -> Void
    let onSettings: () -> Void

    var body: some View {
        ZStack {
            HomeBackground()

            HStack(spacing: 44) {
                heroContent

                visualPanel
            }
            .padding(48)
        }
    }

    private var heroContent: some View {
        VStack(alignment: .leading, spacing: 24) {
            VStack(alignment: .leading, spacing: 10) {
                Text("NeuroPlay")
                    .font(.system(size: 54, weight: .bold, design: .rounded))

                Text("Accessible spatial focus training")
                    .font(.title2)
                    .foregroundStyle(.secondary)

                Text("Select the correct floating sphere using natural Vision Pro interactions. NeuroPlay adapts to your performance and accessibility preferences.")
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .lineSpacing(4)
                    .frame(maxWidth: 470, alignment: .leading)
            }

            HStack(spacing: 10) {
                HomeFeatureBadge(title: "Focus")
                HomeFeatureBadge(title: "Accessible")
                HomeFeatureBadge(title: "Adaptive")
            }

            VStack(alignment: .leading, spacing: 14) {
                Button {
                    onStart()
                } label: {
                    Label("Start Focus Mode", systemImage: "play.fill")
                        .font(.title3.weight(.semibold))
                        .frame(width: 260)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)

                Button {
                    onSettings()
                } label: {
                    Label("Accessibility Settings", systemImage: "accessibility")
                        .font(.title3.weight(.medium))
                        .frame(width: 260)
                }
                .buttonStyle(.bordered)
                .controlSize(.large)
            }
            .padding(.top, 8)
        }
        .padding(36)
        .frame(width: 560, alignment: .leading)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 34))
        .overlay {
            RoundedRectangle(cornerRadius: 34)
                .stroke(.white.opacity(0.18), lineWidth: 1)
        }
    }

    private var visualPanel: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 34)
                .fill(.ultraThinMaterial)
                .overlay {
                    RoundedRectangle(cornerRadius: 34)
                        .stroke(.white.opacity(0.16), lineWidth: 1)
                }

            VStack(spacing: 24) {
                ZStack {
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [
                                    .cyan.opacity(0.95),
                                    .blue.opacity(0.35),
                                    .clear
                                ],
                                center: .center,
                                startRadius: 10,
                                endRadius: 150
                            )
                        )
                        .frame(width: 250, height: 250)
                        .blur(radius: 10)

                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [
                                    .white.opacity(0.95),
                                    .cyan.opacity(0.85),
                                    .blue.opacity(0.65)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 150, height: 150)
                        .overlay(alignment: .topLeading) {
                            Circle()
                                .fill(.white.opacity(0.65))
                                .frame(width: 46, height: 46)
                                .offset(x: 28, y: 28)
                                .blur(radius: 2)
                        }
                        .shadow(color: .cyan.opacity(0.45), radius: 28)
                }

                VStack(spacing: 8) {
                    Text("Spatial Focus")
                        .font(.title2.weight(.bold))

                    Text("A simple game designed around clarity, comfort, and fast feedback.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: 300)
                }

                VStack(alignment: .leading, spacing: 12) {
                    HomeInfoRow(icon: "eye", text: "Look and select naturally")
                    HomeInfoRow(icon: "hand.tap", text: "Tap floating targets")
                    HomeInfoRow(icon: "slider.horizontal.3", text: "Difficulty adapts automatically")
                }
                .padding(.top, 8)
            }
            .padding(32)
        }
        .frame(width: 390, height: 500)
    }
}

private struct HomeBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    .blue.opacity(0.16),
                    .cyan.opacity(0.08),
                    .clear
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Circle()
                .fill(.cyan.opacity(0.14))
                .frame(width: 360, height: 360)
                .blur(radius: 70)
                .offset(x: -360, y: -220)

            Circle()
                .fill(.blue.opacity(0.12))
                .frame(width: 420, height: 420)
                .blur(radius: 90)
                .offset(x: 380, y: 240)
        }
        .ignoresSafeArea()
    }
}

private struct HomeFeatureBadge: View {
    let title: String

    var body: some View {
        Text(title)
            .font(.subheadline.weight(.semibold))
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(.thinMaterial)
            .clipShape(Capsule())
            .overlay {
                Capsule()
                    .stroke(.white.opacity(0.18), lineWidth: 1)
            }
    }
}

private struct HomeInfoRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.headline)
                .frame(width: 26)

            Text(text)
                .font(.body)
        }
        .foregroundStyle(.primary)
    }
}
