import Foundation

struct GameTarget: Identifiable, Codable, Equatable {
    let id: UUID
    let shape: TargetShape
    let color: TargetColor
    let isCorrect: Bool
    let scoreValue: Int

    init(
        id: UUID = UUID(),
        shape: TargetShape = .sphere,
        color: TargetColor,
        isCorrect: Bool,
        scoreValue: Int = GameConstants.correctBaseScore
    ) {
        self.id = id
        self.shape = shape
        self.color = color
        self.isCorrect = isCorrect
        self.scoreValue = scoreValue
    }
}
