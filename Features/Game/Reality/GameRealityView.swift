import SwiftUI
import RealityKit

struct GameRealityView: View {
    let targets: [GameTarget]
    let configuration: DifficultyConfig
    let reduceMotionEnabled: Bool
    let onTargetSelected: (UUID) -> Void
    
    @State private var isHandlingTap = false

    var body: some View {
        RealityView { content in
            let root = SpatialSceneBuilder.buildScene(
                targets: targets,
                configuration: configuration
            )

            content.add(root)
        }
        .gesture(
            SpatialTapGesture()
                .targetedToAnyEntity()
                .onEnded { value in
                    guard !isHandlingTap else { return }

                    let entity = value.entity

                    guard let component = entity.components[TargetComponent.self] else {
                        return
                    }

                    isHandlingTap = true

                    if !reduceMotionEnabled {
                        FeedbackSystem.applyFeedback(
                            to: entity,
                            isCorrect: component.isCorrect
                        )
                    }

                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.18) {
                        onTargetSelected(component.targetID)
                        isHandlingTap = false
                    }
                }
        )
    }
}

