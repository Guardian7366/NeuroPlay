import Foundation
import Observation

@Observable
@MainActor
final class GameViewModel {
    var state: GameState = .idle
    var accessibilityProfile: AccessibilityProfile = .defaultProfile
    var remainingTime: TimeInterval = 0
    var feedbackMessage: String?
    var feedbackIsCorrect: Bool?
    

    private(set) var session: GameSession?
    private(set) var currentRound: RoundState?
    var currentInstruction: String {
        guard let target = currentRound?.targets.first(where: { $0.isCorrect }) else {
            return "Select the correct sphere"
        }

        return "Select the \(target.color.rawValue) sphere"
    }
    private(set) var roundIndex: Int = 0
    private(set) var scoreState: ScoreState = ScoreState()
    private(set) var metrics: SessionMetrics = SessionMetrics()
    private(set) var difficultyConfig: DifficultyConfig = .defaultMVP
    private(set) var summary: SessionSummary?
    private var isProcessingSelection = false
    private let gameLoopSystem: GameLoopSystemProtocol
    private let targetSpawnSystem: TargetSpawnSystemProtocol
    private let interactionSystem: InteractionSystemProtocol
    private let scoringSystem: ScoringSystemProtocol
    private var timerSystem: TimerSystemProtocol
    private let difficultyService: DifficultyAdaptationServiceProtocol
    private let metricsService: SessionMetricsServiceProtocol

    init(
        gameLoopSystem: GameLoopSystemProtocol,
        targetSpawnSystem: TargetSpawnSystemProtocol,
        interactionSystem: InteractionSystemProtocol,
        scoringSystem: ScoringSystemProtocol,
        timerSystem: TimerSystemProtocol,
        difficultyService: DifficultyAdaptationServiceProtocol,
        metricsService: SessionMetricsServiceProtocol
    ) {
        self.gameLoopSystem = gameLoopSystem
        self.targetSpawnSystem = targetSpawnSystem
        self.interactionSystem = interactionSystem
        self.scoringSystem = scoringSystem
        self.timerSystem = timerSystem
        self.difficultyService = difficultyService
        self.metricsService = metricsService

        setupTimerCallbacks()
    }

    func startGame(mode: GameMode = .focus) {
        guard state == .idle || state == .completed else { return }

        state = .preparing

        session = GameSession(
            mode: mode,
            duration: GameConstants.defaultSessionDuration,
            difficulty: .adaptive
        )

        scoreState = ScoreState()
        metrics = SessionMetrics()
        difficultyConfig = resolvedInitialDifficulty()
        summary = nil
        roundIndex = 0
        remainingTime = session?.duration ?? GameConstants.defaultSessionDuration

        startFirstRound()
        startTimer()

        state = .playing
    }

    func pauseGame() {
        guard state == .playing else { return }

        timerSystem.pause()
        state = .paused
    }

    func resumeGame() {
        guard state == .paused else { return }

        timerSystem.resume()
        state = .playing
    }

    func endGame() {
        guard state == .playing || state == .paused else { return }

        state = .completed

        summary = SessionSummary(
            sessionID: session?.id ?? UUID(),
            score: scoreState.totalScore,
            accuracy: metrics.accuracy,
            averageReactionTime: metrics.averageReactionTime,
            maxCombo: scoreState.maxCombo,
            finalDifficulty: session?.difficulty ?? .adaptive
        )

        cleanup()
    }

    func handleTargetSelection(targetID: UUID) {
        guard state == .playing else { return }
        guard !isProcessingSelection else { return }
        guard let currentRound else { return }

        isProcessingSelection = true

        let selectedAt = Date()

        guard let result = interactionSystem.evaluateSelection(
            targetID: targetID,
            roundState: currentRound,
            selectedAt: selectedAt
        ) else {
            feedbackMessage = nil
            feedbackIsCorrect = nil
            isProcessingSelection = false
            return
        }

        feedbackMessage = result.isCorrect ? "Correct!" : "Try again!"
        feedbackIsCorrect = result.isCorrect

        scoreState = scoringSystem.applyResult(
            result,
            currentScore: scoreState
        )

        metrics = metricsService.record(
            result: result,
            currentMetrics: metrics,
            currentCombo: scoreState.currentCombo
        )

        difficultyConfig = difficultyService.updateDifficulty(
            metrics: metrics,
            currentConfig: difficultyConfig,
            accessibilityProfile: accessibilityProfile
        )

        startNextRound()

        Task { @MainActor in
            try? await Task.sleep(nanoseconds: 120_000_000)
            isProcessingSelection = false
        }
    }
}

private extension GameViewModel {
    func setupTimerCallbacks() {
        timerSystem.onTick = { [weak self] time in
            Task { @MainActor in
                self?.remainingTime = time
            }
        }

        timerSystem.onCompleted = { [weak self] in
            Task { @MainActor in
                self?.endGame()
            }
        }
    }

    func startFirstRound() {
        roundIndex = 1
        generateRound()
    }

    func startNextRound() {
        roundIndex += 1
        generateRound()
    }

    func generateRound() {
        let configuration = RoundConfiguration(
            roundIndex: roundIndex,
            difficultyConfig: difficultyConfig,
            accessibilityProfile: accessibilityProfile
        )

        let targets = targetSpawnSystem.generateTargets(
            configuration: configuration
        )

        currentRound = RoundState(
            roundIndex: roundIndex,
            targets: targets
        )
    }

    func startTimer() {
        timerSystem.start(
            duration: session?.duration ?? GameConstants.defaultSessionDuration
        )
    }

    func cleanup() {
        currentRound = nil
        timerSystem.stop()
    }
    
    func resolvedInitialDifficulty() -> DifficultyConfig {
        var config = DifficultyConfig.defaultMVP

        if accessibilityProfile.motionSensitivityEnabled {
            config.movementSpeed = 0.0
        }

        if accessibilityProfile.largeTargetsEnabled {
            config.targetScale = min(
                GameConstants.maxTargetScale,
                max(config.targetScale, 0.16)
            )
        }
        
        config.highContrastEnabled = accessibilityProfile.highContrastEnabled
        
        return config
    }
}

