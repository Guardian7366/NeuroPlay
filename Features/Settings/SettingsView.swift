import SwiftUI

struct SettingsView: View {
    @Binding var profile: AccessibilityProfile

    let onBack: () -> Void

    var body: some View {
        ZStack {
            SettingsBackground()

            HStack(spacing: 34) {
                settingsPanel

                previewPanel
            }
            .padding(.horizontal, 44)
            .padding(.vertical, 36)
        }
    }

    private var settingsPanel: some View {
        VStack(alignment: .leading, spacing: 22) {
            header

            VStack(spacing: 14) {
                AccessibilityOptionCard(
                    icon: "circle.grid.2x2.fill",
                    title: "Large Targets",
                    description: "Increase sphere size for easier selection and improved comfort.",
                    accentColor: .cyan,
                    isOn: $profile.largeTargetsEnabled
                )

                AccessibilityOptionCard(
                    icon: "figure.walk.motion",
                    title: "Reduce Motion",
                    description: "Reduce animated feedback and movement for a calmer experience.",
                    accentColor: .blue,
                    isOn: $profile.motionSensitivityEnabled
                )

                AccessibilityOptionCard(
                    icon: "circle.lefthalf.filled",
                    title: "High Contrast",
                    description: "Use stronger colors to make targets easier to distinguish.",
                    accentColor: .yellow,
                    isOn: $profile.highContrastEnabled
                )
            }

            Spacer(minLength: 10)

            Button {
                onBack()
            } label: {
                Label("Back to Home", systemImage: "chevron.left.circle.fill")
                    .font(.title3.weight(.semibold))
                    .frame(width: 260)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .padding(.horizontal, 40)
        .padding(.vertical, 34)
        .frame(width: 680, height: 600, alignment: .leading)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 38))
        .overlay {
            RoundedRectangle(cornerRadius: 38)
                .stroke(.white.opacity(0.18), lineWidth: 1)
        }
        .shadow(color: .cyan.opacity(0.14), radius: 28)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Accessibility")
                .font(.system(size: 50, weight: .bold, design: .rounded))

            Text("Customize NeuroPlay for comfort, clarity, and focus.")
                .font(.title3)
                .foregroundStyle(.secondary)
                .lineSpacing(4)
                .frame(maxWidth: 560, alignment: .leading)
        }
    }

    private var previewPanel: some View {
        VStack(spacing: 20) {
            previewSphereScene

            VStack(spacing: 8) {
                Text("Comfort Preview")
                    .font(.title2.weight(.bold))

                Text(previewDescription)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .frame(maxWidth: 340)
                    .lineLimit(3)
                    .minimumScaleFactor(0.82)
            }

            VStack(spacing: 10) {
                SettingsStatusRow(
                    title: "Target Size",
                    value: profile.largeTargetsEnabled ? "Large" : "Standard",
                    icon: "circle.grid.2x2.fill"
                )

                SettingsStatusRow(
                    title: "Motion",
                    value: profile.motionSensitivityEnabled ? "Reduced" : "Standard",
                    icon: "figure.walk.motion"
                )

                SettingsStatusRow(
                    title: "Contrast",
                    value: profile.highContrastEnabled ? "High" : "Standard",
                    icon: "circle.lefthalf.filled"
                )
            }
            .padding(.top, 2)
        }
        .padding(.horizontal, 34)
        .padding(.vertical, 30)
        .frame(width: 440, height: 600)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 38))
        .overlay {
            RoundedRectangle(cornerRadius: 38)
                .stroke(.white.opacity(0.18), lineWidth: 1)
        }
        .shadow(color: .blue.opacity(0.12), radius: 24)
    }

    private var previewSphereScene: some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            .cyan.opacity(0.75),
                            .blue.opacity(0.22),
                            .clear
                        ],
                        center: .center,
                        startRadius: 10,
                        endRadius: 145
                    )
                )
                .frame(width: 270, height: 270)
                .blur(radius: 12)

            Circle()
                .stroke(.white.opacity(0.22), lineWidth: 2)
                .frame(width: 220, height: 220)

            Circle()
                .stroke(.cyan.opacity(0.36), lineWidth: 3)
                .frame(width: 178, height: 178)

            SettingsPreviewSphere(
                color: previewMainColor,
                size: profile.largeTargetsEnabled ? 132 : 108
            )

            SettingsMiniSphere(color: .red)
                .offset(x: -102, y: -70)

            SettingsMiniSphere(color: .yellow)
                .offset(x: 102, y: -38)

            SettingsMiniSphere(color: .green)
                .offset(x: 80, y: 94)
        }
        .frame(width: 300, height: 260)
    }

    private var previewMainColor: Color {
        profile.highContrastEnabled ? .cyan : .blue
    }

    private var previewDescription: String {
        if profile.largeTargetsEnabled && profile.highContrastEnabled {
            return "Larger targets and stronger colors are enabled for maximum clarity."
        }

        if profile.largeTargetsEnabled {
            return "Targets will appear larger during gameplay for easier selection."
        }

        if profile.highContrastEnabled {
            return "Target colors will appear stronger and easier to distinguish."
        }

        if profile.motionSensitivityEnabled {
            return "Motion feedback is reduced for a calmer visual experience."
        }

        return "Your current setup uses the standard NeuroPlay visual experience."
    }
}

private struct AccessibilityOptionCard: View {
    let icon: String
    let title: String
    let description: String
    let accentColor: Color

    @Binding var isOn: Bool

    var body: some View {
        HStack(spacing: 18) {
            ZStack {
                RoundedRectangle(cornerRadius: 18)
                    .fill(accentColor.opacity(isOn ? 0.24 : 0.12))
                    .frame(width: 60, height: 60)

                Image(systemName: icon)
                    .font(.title2.weight(.bold))
                    .foregroundStyle(isOn ? accentColor : .secondary)
            }

            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.title3.weight(.bold))

                Text(description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineSpacing(3)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 12)

            Toggle("", isOn: $isOn)
                .labelsHidden()
                .toggleStyle(.switch)
                .scaleEffect(1.12)
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 15)
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay {
            RoundedRectangle(cornerRadius: 24)
                .stroke(
                    isOn ? accentColor.opacity(0.35) : .white.opacity(0.12),
                    lineWidth: 1.2
                )
        }
        .animation(.easeOut(duration: 0.18), value: isOn)
    }
}

private struct SettingsPreviewSphere: View {
    let color: Color
    let size: CGFloat

    var body: some View {
        Circle()
            .fill(
                LinearGradient(
                    colors: [
                        .white.opacity(0.95),
                        color.opacity(0.9),
                        color.opacity(0.65)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(width: size, height: size)
            .overlay(alignment: .topLeading) {
                Circle()
                    .fill(.white.opacity(0.75))
                    .frame(width: size * 0.28, height: size * 0.28)
                    .offset(x: size * 0.20, y: size * 0.18)
                    .blur(radius: 1.5)
            }
            .shadow(color: color.opacity(0.48), radius: 24)
            .animation(.easeOut(duration: 0.2), value: size)
            .animation(.easeOut(duration: 0.2), value: color)
    }
}

private struct SettingsMiniSphere: View {
    let color: Color

    var body: some View {
        Circle()
            .fill(
                LinearGradient(
                    colors: [
                        .white.opacity(0.7),
                        color.opacity(0.9),
                        color.opacity(0.65)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(width: 40, height: 40)
            .shadow(color: color.opacity(0.32), radius: 11)
    }
}

private struct SettingsStatusRow: View {
    let title: String
    let value: String
    let icon: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.headline)
                .frame(width: 28)

            Text(title)
                .font(.subheadline.weight(.semibold))

            Spacer()

            Text(value)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(.secondary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}

private struct SettingsBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    .cyan.opacity(0.13),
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
                .offset(x: -420, y: -260)

            Circle()
                .fill(.blue.opacity(0.12))
                .frame(width: 440, height: 440)
                .blur(radius: 100)
                .offset(x: 430, y: 260)

            Circle()
                .fill(.green.opacity(0.08))
                .frame(width: 300, height: 300)
                .blur(radius: 80)
                .offset(x: 90, y: -300)
        }
        .ignoresSafeArea()
    }
}
