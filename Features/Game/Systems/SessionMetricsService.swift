import Foundation

final class SessionMetricsService: SessionMetricsServiceProtocol {
    func record(
        result: InteractionResult,
        currentMetrics: SessionMetrics,
        currentCombo: Int
    ) -> SessionMetrics {
        var metrics = currentMetrics

        metrics.totalInteractions += 1

        if result.isCorrect {
            metrics.correctHits += 1
        } else {
            metrics.wrongHits += 1
        }

        metrics.reactionTimes.append(result.reactionTime)
        metrics.maxCombo = max(metrics.maxCombo, currentCombo)

        return metrics
    }
}
