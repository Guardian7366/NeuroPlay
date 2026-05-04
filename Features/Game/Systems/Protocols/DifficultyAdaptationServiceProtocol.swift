import Foundation

protocol DifficultyAdaptationServiceProtocol {
    func updateDifficulty(
        metrics: SessionMetrics,
        currentConfig: DifficultyConfig,
        accessibilityProfile: AccessibilityProfile
    ) -> DifficultyConfig
}
