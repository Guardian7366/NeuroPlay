import Foundation

protocol GameLoopSystemProtocol {
    func startGame()
    func pauseGame()
    func resumeGame()
    func completeGame()
    func failGame(reason: String)
}

