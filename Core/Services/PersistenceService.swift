import Foundation

enum PersistenceService {
    private static let onboardingCompletedKey = "neuroplay_onboarding_completed"

    private static let largeTargetsKey = "neuroplay_large_targets"
    private static let reduceMotionKey = "neuroplay_reduce_motion"
    private static let highContrastKey = "neuroplay_high_contrast"

    static var hasCompletedOnboarding: Bool {
        get {
            UserDefaults.standard.bool(forKey: onboardingCompletedKey)
        }
        set {
            UserDefaults.standard.set(newValue, forKey: onboardingCompletedKey)
        }
    }

    static func loadAccessibilityProfile() -> AccessibilityProfile {
        var profile = AccessibilityProfile.defaultProfile

        profile.largeTargetsEnabled = UserDefaults.standard.bool(forKey: largeTargetsKey)
        profile.motionSensitivityEnabled = UserDefaults.standard.bool(forKey: reduceMotionKey)
        profile.highContrastEnabled = UserDefaults.standard.bool(forKey: highContrastKey)

        return profile
    }

    static func saveAccessibilityProfile(_ profile: AccessibilityProfile) {
        UserDefaults.standard.set(profile.largeTargetsEnabled, forKey: largeTargetsKey)
        UserDefaults.standard.set(profile.motionSensitivityEnabled, forKey: reduceMotionKey)
        UserDefaults.standard.set(profile.highContrastEnabled, forKey: highContrastKey)
    }
}
