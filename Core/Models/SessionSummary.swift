import Foundation

struct SessionSummary: Identifiable, Codable, Equatable {
    let id: UUID
    let sessionID: UUID
    let score: Int
    let accuracy: Double
    let averageReactionTime: TimeInterval
    let maxCombo: Int
    let finalDifficulty: GameDifficulty
    let completedAt: Date

    init(
        id: UUID = UUID(),
        sessionID: UUID,
        score: Int,
        accuracy: Double,
        averageReactionTime: TimeInterval,
        maxCombo: Int,
        finalDifficulty: GameDifficulty,
        completedAt: Date = Date()
    ) {
        self.id = id
        self.sessionID = sessionID
        self.score = score
        self.accuracy = accuracy
        self.averageReactionTime = averageReactionTime
        self.maxCombo = maxCombo
        self.finalDifficulty = finalDifficulty
        self.completedAt = completedAt
    }
}
