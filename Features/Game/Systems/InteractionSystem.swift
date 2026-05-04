import Foundation

final class InteractionSystem: InteractionSystemProtocol {
    func evaluateSelection(
        targetID: UUID,
        roundState: RoundState,
        selectedAt: Date
    ) -> InteractionResult? {
        guard let target = roundState.targets.first(where: { $0.id == targetID }) else {
            return nil
        }

        let reactionTime = selectedAt.timeIntervalSince(roundState.startedAt)

        return InteractionResult(
            targetID: target.id,
            isCorrect: target.isCorrect,
            reactionTime: reactionTime,
            timestamp: selectedAt
        )
    }
}
