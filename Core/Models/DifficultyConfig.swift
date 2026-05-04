import Foundation

struct DifficultyConfig: Codable, Equatable {
    var distractorCount: Int
    var targetScale: Float
    var movementSpeed: Float
    var spawnDistanceMin: Float
    var spawnDistanceMax: Float
    var highContrastEnabled: Bool

    static let defaultMVP = DifficultyConfig(
        distractorCount: 2,
        targetScale: 0.12,
        movementSpeed: 0.0,
        spawnDistanceMin: 0.6,
        spawnDistanceMax: 1.5,
        highContrastEnabled: false
    )
}

