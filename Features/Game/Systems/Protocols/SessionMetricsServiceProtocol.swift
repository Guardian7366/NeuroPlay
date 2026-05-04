import Foundation

protocol SessionMetricsServiceProtocol {
    func record(
        result: InteractionResult,
        currentMetrics: SessionMetrics,
        currentCombo: Int
    ) -> SessionMetrics
}

