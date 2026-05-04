import Foundation

enum GameDifficulty: String, CaseIterable, Identifiable, Codable {
    case easy
    case normal
    case hard
    case adaptive

    var id: String { rawValue }
}

