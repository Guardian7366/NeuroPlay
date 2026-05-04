import SwiftUI

struct GamePlayField: View {
    let targets: [GameTarget]
    let configuration: DifficultyConfig
    let reduceMotionEnabled: Bool
    let onTargetSelected: (UUID) -> Void

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 36)
                .fill(.regularMaterial)
                .overlay {
                    RoundedRectangle(cornerRadius: 36)
                        .stroke(.white.opacity(0.18), lineWidth: 1)
                }
                .shadow(color: .cyan.opacity(0.12), radius: 24)

            VStack(spacing: 0) {
                header

                InstructionBanner(
                    color: correctTarget?.color,
                    text: instructionText
                )
                .padding(.horizontal, 30)
                .padding(.top, 14)

                Spacer()
            }

            GameRealityView(
                targets: targets,
                configuration: configuration,
                reduceMotionEnabled: reduceMotionEnabled,
                onTargetSelected: onTargetSelected
            )
            .frame(width: 660, height: 360)
            .offset(y: 5)
        }
        .frame(width: 760, height: 560)
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Spatial Field")
                    .font(.headline.weight(.bold))

                Text("Choose the sphere that matches the instruction")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text("\(targets.count) targets")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background(.thinMaterial)
                .clipShape(Capsule())
        }
        .padding(.horizontal, 30)
        .padding(.top, 24)
    }

    private var correctTarget: GameTarget? {
        targets.first(where: { $0.isCorrect })
    }

    private var instructionText: String {
        guard let correctTarget else {
            return "Select the correct sphere"
        }

        return "Select the \(correctTarget.color.rawValue) sphere"
    }
}

private struct InstructionBanner: View {
    let color: TargetColor?
    let text: String

    var body: some View {
        HStack(spacing: 14) {
            Circle()
                .fill(displayColor)
                .frame(width: 24, height: 24)
                .shadow(color: displayColor.opacity(0.45), radius: 8)

            Text(text)
                .font(.title3.weight(.bold))
                .lineLimit(1)
                .minimumScaleFactor(0.8)

            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 15)
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .stroke(displayColor.opacity(0.35), lineWidth: 1.2)
        }
    }

    private var displayColor: Color {
        switch color {
        case .blue:
            return .blue
        case .green:
            return .green
        case .yellow:
            return .yellow
        case .red:
            return .red
        case .none:
            return .cyan
        }
    }
}
