import Foundation

final class TargetSpawnSystem: TargetSpawnSystemProtocol {
    func generateTargets(configuration: RoundConfiguration) -> [GameTarget] {
        let distractorCount = min(
            max(
                configuration.difficultyConfig.distractorCount,
                GameConstants.minDistractors
            ),
            GameConstants.maxDistractorsMVP
        )

        let correctColor = TargetColor.allCases.randomElement() ?? .blue

        var availableDistractorColors = TargetColor.allCases.filter {
            $0 != correctColor
        }

        availableDistractorColors.shuffle()

        var targets: [GameTarget] = [
            GameTarget(
                shape: .sphere,
                color: correctColor,
                isCorrect: true
            )
        ]

        for index in 0..<distractorCount {
            let color = availableDistractorColors[
                index % availableDistractorColors.count
            ]

            targets.append(
                GameTarget(
                    shape: .sphere,
                    color: color,
                    isCorrect: false
                )
            )
        }

        targets.shuffle()

        return targets
    }
}
