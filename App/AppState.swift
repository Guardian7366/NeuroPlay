import Foundation
import Observation

@Observable
final class AppState {
    var currentScreen: AppScreen
    var gameViewModel: GameViewModel?
    var accessibilityProfile: AccessibilityProfile {
        didSet {
            PersistenceService.saveAccessibilityProfile(accessibilityProfile)
        }
    }

    init() {
        currentScreen = PersistenceService.hasCompletedOnboarding ? .home : .onboarding
        accessibilityProfile = PersistenceService.loadAccessibilityProfile()
    }
}
