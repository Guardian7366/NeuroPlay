import Foundation

struct GameSession: Identifiable, Codable, Equatable {
    let id: UUID
    let mode: GameMode
    let duration: TimeInterval
    let difficulty: GameDifficulty
    let startedAt: Date

    init(
        id: UUID = UUID(),
        mode: GameMode,
        duration: TimeInterval = GameConstants.defaultSessionDuration,
        difficulty: GameDifficulty = .adaptive,
        startedAt: Date = Date()
    ) {
        self.id = id
        self.mode = mode
        self.duration = duration
        self.difficulty = difficulty
        self.startedAt = startedAt
    }
}
