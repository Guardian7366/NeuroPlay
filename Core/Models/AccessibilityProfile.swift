import Foundation

struct AccessibilityProfile: Codable, Equatable {
    var preferredInteractionMethod: InteractionMethod
    var motionSensitivityEnabled: Bool
    var highContrastEnabled: Bool
    var largeTargetsEnabled: Bool
    var extendedTimeEnabled: Bool
    var voiceEnabled: Bool
    var dwellEnabled: Bool

    static let defaultProfile = AccessibilityProfile(
        preferredInteractionMethod: .gazeAndPinch,
        motionSensitivityEnabled: false,
        highContrastEnabled: false,
        largeTargetsEnabled: false,
        extendedTimeEnabled: false,
        voiceEnabled: false,
        dwellEnabled: false
    )
}

