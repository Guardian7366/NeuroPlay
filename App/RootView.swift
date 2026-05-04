import SwiftUI

struct RootView: View {
    @State private var appState = AppState()

    var body: some View {
        switch appState.currentScreen {
        case .home:
            HomeView(
                onStart: {
                    let viewModel = GameFactory.makeGameViewModel()
                    viewModel.accessibilityProfile = appState.accessibilityProfile
                    viewModel.startGame()
                    
                    appState.gameViewModel = viewModel
                    appState.currentScreen = .game
                },
                onSettings: {
                    appState.currentScreen = .settings
                }
            )
            
        case .game:
            if let viewModel = appState.gameViewModel {
                GameView(viewModel: viewModel)
                    .onChange(of: viewModel.state) { _, newState in
                        if newState == .completed {
                            appState.currentScreen = .results
                        }
                    }
            } else {
                Text("No active game")
            }
            
        case .results:
            if let viewModel = appState.gameViewModel,
               let summary = viewModel.summary {
                ResultsView(
                    summary: summary,
                    onReplay: {
                        let newViewModel = GameFactory.makeGameViewModel()
                        newViewModel.accessibilityProfile = appState.accessibilityProfile
                        newViewModel.startGame()
                        
                        appState.gameViewModel = newViewModel
                        appState.currentScreen = .game
                    },
                    onExit: {
                        appState.gameViewModel = nil
                        appState.currentScreen = .home
                    }
                )
            } else {
                Text("No results available")
            }
            
        case .settings:
            SettingsView(
                profile: Binding(
                    get: {
                        appState.accessibilityProfile
                    },
                    set: { newValue in
                        appState.accessibilityProfile = newValue
                    }
                ),
                onBack: {
                    appState.currentScreen = .home
                }
            )
            
        case .onboarding:
            OnboardingView {
                PersistenceService.hasCompletedOnboarding = true
                appState.currentScreen = .home
            }
        }
    }
}
