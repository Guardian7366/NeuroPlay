import Foundation

struct RoundConfiguration: Codable, Equatable {
    let roundIndex: Int
    let difficultyConfig: DifficultyConfig
    let accessibilityProfile: AccessibilityProfile
}

