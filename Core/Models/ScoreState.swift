import Foundation

struct ScoreState: Codable, Equatable {
    var totalScore: Int
    var currentCombo: Int
    var maxCombo: Int

    init(
        totalScore: Int = 0,
        currentCombo: Int = 0,
        maxCombo: Int = 0
    ) {
        self.totalScore = totalScore
        self.currentCombo = currentCombo
        self.maxCombo = maxCombo
    }
}
