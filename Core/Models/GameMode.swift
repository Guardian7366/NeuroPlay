import Foundation

enum GameMode: String, CaseIterable, Identifiable, Codable {
    case focus
    case reach
    case voice
    case memory

    var id: String { rawValue }
}
