import Foundation

struct SessionMetrics: Codable, Equatable {
    var totalInteractions: Int
    var correctHits: Int
    var wrongHits: Int
    var reactionTimes: [TimeInterval]
    var maxCombo: Int

    init(
        totalInteractions: Int = 0,
        correctHits: Int = 0,
        wrongHits: Int = 0,
        reactionTimes: [TimeInterval] = [],
        maxCombo: Int = 0
    ) {
        self.totalInteractions = totalInteractions
        self.correctHits = correctHits
        self.wrongHits = wrongHits
        self.reactionTimes = reactionTimes
        self.maxCombo = maxCombo
    }

    var accuracy: Double {
        guard totalInteractions > 0 else { return 0 }
        return Double(correctHits) / Double(totalInteractions)
    }

    var averageReactionTime: TimeInterval {
        guard !reactionTimes.isEmpty else { return 0 }
        return reactionTimes.reduce(0, +) / Double(reactionTimes.count)
    }
}

