import Foundation

protocol InteractionSystemProtocol {
    func evaluateSelection(
        targetID: UUID,
        roundState: RoundState,
        selectedAt: Date
    ) -> InteractionResult?
}
