import Foundation

final class ScoringSystem: ScoringSystemProtocol {
    func applyResult(
        _ result: InteractionResult,
        currentScore: ScoreState
    ) -> ScoreState {
        var newScore = currentScore

        if result.isCorrect {
            var points = GameConstants.correctBaseScore

            if result.reactionTime < GameConstants.fastReactionThreshold {
                points += GameConstants.fastReactionBonus
            } else if result.reactionTime < GameConstants.mediumReactionThreshold {
                points += GameConstants.mediumReactionBonus
            }

            newScore.currentCombo += 1

            if newScore.currentCombo == 3 {
                points += GameConstants.comboThreeBonus
            } else if newScore.currentCombo == 5 {
                points += GameConstants.comboFiveBonus
            }

            newScore.maxCombo = max(newScore.maxCombo, newScore.currentCombo)
            newScore.totalScore += points
        } else {
            newScore.totalScore -= GameConstants.wrongBasePenalty
            newScore.currentCombo = 0
        }

        return newScore
    }
}
