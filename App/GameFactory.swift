import Foundation

enum GameFactory {
    @MainActor
    static func makeGameViewModel() -> GameViewModel {
        let gameLoop = GameLoopSystem()
        let targetSpawn = TargetSpawnSystem()
        let interaction = InteractionSystem()
        let scoring = ScoringSystem()
        let timer = TimerSystem()
        let difficulty = DifficultyAdaptationService()
        let metrics = SessionMetricsService()

        return GameViewModel(
            gameLoopSystem: gameLoop,
            targetSpawnSystem: targetSpawn,
            interactionSystem: interaction,
            scoringSystem: scoring,
            timerSystem: timer,
            difficultyService: difficulty,
            metricsService: metrics
        )
    }
}
