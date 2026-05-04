import Foundation

enum GameState: Equatable {
    case idle
    case preparing
    case playing
    case paused
    case completed
    case failed(reason: String)
}
