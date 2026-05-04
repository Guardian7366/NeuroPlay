import Foundation

struct InteractionResult: Identifiable, Codable, Equatable {
    let id: UUID
    let targetID: UUID
    let isCorrect: Bool
    let reactionTime: TimeInterval
    let timestamp: Date

    init(
        id: UUID = UUID(),
        targetID: UUID,
        isCorrect: Bool,
        reactionTime: TimeInterval,
        timestamp: Date = Date()
    ) {
        self.id = id
        self.targetID = targetID
        self.isCorrect = isCorrect
        self.reactionTime = reactionTime
        self.timestamp = timestamp
    }
}
