import Foundation

enum GameConstants {
    static let defaultSessionDuration: TimeInterval = 60

    static let correctBaseScore: Int = 10
    static let wrongBasePenalty: Int = 5

    static let fastReactionThreshold: TimeInterval = 1.0
    static let mediumReactionThreshold: TimeInterval = 2.0

    static let fastReactionBonus: Int = 5
    static let mediumReactionBonus: Int = 2

    static let comboThreeBonus: Int = 5
    static let comboFiveBonus: Int = 10

    static let minDistractors: Int = 1
    static let maxDistractorsMVP: Int = 5

    static let minTargetScale: Float = 0.08
    static let maxTargetScale: Float = 0.20

    static let minSpawnDistance: Float = 0.6
    static let maxSpawnDistance: Float = 1.5
}

