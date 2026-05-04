import SwiftUI

struct GameView: View {
    @Bindable var viewModel: GameViewModel

    var body: some View {
        ZStack {
            GameScreenBackground()

            if let currentRound = viewModel.currentRound {
                HStack(alignment: .center, spacing: 28) {
                    GameStatsPanel(
                        instruction: instruction(for: currentRound),
                        score: viewModel.scoreState.totalScore,
                        time: viewModel.remainingTime,
                        accuracy: viewModel.metrics.accuracy,
                        feedbackMessage: viewModel.feedbackMessage,
                        feedbackIsCorrect: viewModel.feedbackIsCorrect
                    )

                    GamePlayField(
                        targets: currentRound.targets,
                        configuration: viewModel.difficultyConfig,
                        reduceMotionEnabled: viewModel.accessibilityProfile.motionSensitivityEnabled,
                        onTargetSelected: { id in
                            viewModel.handleTargetSelection(targetID: id)
                        }
                    )
                    .id(currentRound.id)

                    GamePausePanel {
                        viewModel.pauseGame()
                    }
                }
                .padding(.horizontal, 34)
                .padding(.vertical, 30)
            } else {
                Text("Preparing game...")
                    .font(.title)
                    .padding(32)
                    .background(.regularMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 24))
            }

            if viewModel.state == .paused {
                ZStack {
                    Color.black.opacity(0.42)
                        .ignoresSafeArea()

                    LinearGradient(
                        colors: [
                            .cyan.opacity(0.10),
                            .blue.opacity(0.06),
                            .clear
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .ignoresSafeArea()
                }

                PauseMenuView(
                    onResume: {
                        viewModel.resumeGame()
                    },
                    onEndGame: {
                        viewModel.endGame()
                    }
                )
            }
        }
    }

    private func instruction(for round: RoundState) -> String {
        guard let target = round.targets.first(where: { $0.isCorrect }) else {
            return "Select the correct sphere"
        }

        return "Select the \(target.color.rawValue) sphere"
    }
}

private struct GameScreenBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    .cyan.opacity(0.10),
                    .blue.opacity(0.06),
                    .clear
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Circle()
                .fill(.cyan.opacity(0.10))
                .frame(width: 420, height: 420)
                .blur(radius: 100)
                .offset(x: -480, y: -280)

            Circle()
                .fill(.blue.opacity(0.08))
                .frame(width: 460, height: 460)
                .blur(radius: 110)
                .offset(x: 480, y: 290)
        }
        .ignoresSafeArea()
    }
}
