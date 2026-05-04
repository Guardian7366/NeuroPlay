import SwiftUI

struct PauseMenuView: View {
    let onResume: () -> Void
    let onEndGame: () -> Void

    var body: some View {
        ZStack {
            pauseGlow

            VStack(spacing: 26) {
                pauseVisual

                VStack(spacing: 10) {
                    Text("Game Paused")
                        .font(.system(size: 44, weight: .bold, design: .rounded))

                    Text("Take a calm moment. Your progress is safe")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                        .frame(maxWidth: 460)
                }

                HStack(spacing: 16) {
                    Button {
                        onResume()
                    } label: {
                        Label("Resume", systemImage: "play.fill")
                            .font(.title3.weight(.semibold))
                            .frame(width: 180)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)

                    Button {
                        onEndGame()
                    } label: {
                        Label("End Game", systemImage: "flag.checkered")
                            .font(.title3.weight(.semibold))
                            .frame(width: 180)
                    }
                    .buttonStyle(.bordered)
                    .controlSize(.large)
                }
                .padding(.top, 6)

                pauseHint
            }
            .padding(.horizontal, 42)
            .padding(.vertical, 36)
            .frame(width: 680, height: 520)
            .background(.regularMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 40))
            .overlay {
                RoundedRectangle(cornerRadius: 40)
                    .stroke(.white.opacity(0.22), lineWidth: 1.2)
            }
            .shadow(color: .cyan.opacity(0.22), radius: 34)
        }
    }

    private var pauseVisual: some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            .cyan.opacity(0.55),
                            .blue.opacity(0.18),
                            .clear
                        ],
                        center: .center,
                        startRadius: 10,
                        endRadius: 120
                    )
                )
                .frame(width: 230, height: 230)
                .blur(radius: 12)

            Circle()
                .stroke(.white.opacity(0.22), lineWidth: 2)
                .frame(width: 176, height: 176)

            Circle()
                .stroke(.cyan.opacity(0.32), lineWidth: 3)
                .frame(width: 138, height: 138)

            Circle()
                .fill(
                    LinearGradient(
                        colors: [
                            .white.opacity(0.95),
                            .cyan.opacity(0.86),
                            .blue.opacity(0.62)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 92, height: 92)
                .overlay(alignment: .topLeading) {
                    Circle()
                        .fill(.white.opacity(0.75))
                        .frame(width: 26, height: 26)
                        .offset(x: 20, y: 18)
                        .blur(radius: 1.2)
                }
                .shadow(color: .cyan.opacity(0.45), radius: 24)

            PauseMiniSphere(color: .green)
                .offset(x: -88, y: -42)

            PauseMiniSphere(color: .yellow)
                .offset(x: 90, y: -26)

            PauseMiniSphere(color: .red)
                .offset(x: 72, y: 70)
        }
        .frame(width: 250, height: 190)
    }

    private var pauseGlow: some View {
        ZStack {
            Circle()
                .fill(.cyan.opacity(0.16))
                .frame(width: 460, height: 460)
                .blur(radius: 90)

            Circle()
                .fill(.blue.opacity(0.10))
                .frame(width: 360, height: 360)
                .blur(radius: 80)
                .offset(x: 160, y: 110)
        }
    }

    private var pauseHint: some View {
        HStack(spacing: 10) {
            Image(systemName: "timer")
                .font(.headline)

            Text("The timer is paused while this menu is open.")
                .font(.subheadline.weight(.medium))
        }
        .foregroundStyle(.secondary)
        .padding(.horizontal, 18)
        .padding(.vertical, 12)
        .background(.thinMaterial)
        .clipShape(Capsule())
        .overlay {
            Capsule()
                .stroke(.white.opacity(0.14), lineWidth: 1)
        }
    }
}

private struct PauseMiniSphere: View {
    let color: Color

    var body: some View {
        Circle()
            .fill(
                LinearGradient(
                    colors: [
                        .white.opacity(0.72),
                        color.opacity(0.92),
                        color.opacity(0.68)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(width: 40, height: 40)
            .shadow(color: color.opacity(0.36), radius: 12)
    }
}
