import Foundation

final class DifficultyAdaptationService: DifficultyAdaptationServiceProtocol {
    func updateDifficulty(
        metrics: SessionMetrics,
        currentConfig: DifficultyConfig,
        accessibilityProfile: AccessibilityProfile
    ) -> DifficultyConfig {
        guard metrics.totalInteractions >= 3 else {
            return applyAccessibilityRules(
                to: normalizedVisualConfig(currentConfig),
                profile: accessibilityProfile
            )
        }

        var newConfig = normalizedVisualConfig(currentConfig)

        if metrics.accuracy < 0.60 {
            newConfig = reduceDifficulty(newConfig)
        } else if metrics.accuracy > 0.85 || metrics.maxCombo >= 4 {
            newConfig = increaseDifficulty(newConfig)
        }

        return applyAccessibilityRules(
            to: newConfig,
            profile: accessibilityProfile
        )
    }
}

private extension DifficultyAdaptationService {
    func reduceDifficulty(_ config: DifficultyConfig) -> DifficultyConfig {
        var newConfig = config

        newConfig.distractorCount = max(
            GameConstants.minDistractors,
            config.distractorCount - 1
        )

        newConfig.movementSpeed = max(
            0.0,
            config.movementSpeed - 0.01
        )

        return newConfig
    }

    func increaseDifficulty(_ config: DifficultyConfig) -> DifficultyConfig {
        var newConfig = config

        newConfig.distractorCount = min(
            GameConstants.maxDistractorsMVP,
            config.distractorCount + 1
        )

        newConfig.movementSpeed = min(
            0.05,
            config.movementSpeed + 0.01
        )

        return newConfig
    }

    func normalizedVisualConfig(_ config: DifficultyConfig) -> DifficultyConfig {
        var newConfig = config

        /*
         El tamaño visual NO lo cambia la dificultad.
         Solo lo cambia Large Targets.
        */
        newConfig.targetScale = DifficultyConfig.defaultMVP.targetScale

        return newConfig
    }

    func applyAccessibilityRules(
        to config: DifficultyConfig,
        profile: AccessibilityProfile
    ) -> DifficultyConfig {
        var newConfig = config

        if profile.motionSensitivityEnabled {
            newConfig.movementSpeed = 0.0
        }

        if profile.largeTargetsEnabled {
            newConfig.targetScale = min(
                GameConstants.maxTargetScale,
                max(newConfig.targetScale, 0.16)
            )
        }

        newConfig.highContrastEnabled = profile.highContrastEnabled

        return newConfig
    }
}
