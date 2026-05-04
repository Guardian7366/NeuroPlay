import Foundation

protocol ScoringSystemProtocol {
    func applyResult(
        _ result: InteractionResult,
        currentScore: ScoreState
    ) -> ScoreState
}
