import RealityKit
import SwiftUI

enum FeedbackSystem {
    static func applyFeedback(
        to entity: Entity,
        isCorrect: Bool
    ) {
        guard let modelEntity = entity as? ModelEntity else { return }

        let originalTransform = modelEntity.transform

        addPulseHalo(
            to: modelEntity,
            isCorrect: isCorrect
        )

        modelEntity.move(
            to: Transform(
                scale: originalTransform.scale * 1.12,
                rotation: originalTransform.rotation,
                translation: originalTransform.translation
            ),
            relativeTo: modelEntity.parent,
            duration: 0.08,
            timingFunction: .easeOut
        )

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.09) {
            modelEntity.move(
                to: originalTransform,
                relativeTo: modelEntity.parent,
                duration: 0.08,
                timingFunction: .easeIn
            )
        }
    }
}

private extension FeedbackSystem {
    static func addPulseHalo(
        to modelEntity: ModelEntity,
        isCorrect: Bool
    ) {
        let radius = estimatedRadius(for: modelEntity) * 1.28

        let halo = ModelEntity(
            mesh: .generateSphere(radius: radius),
            materials: [makeHaloMaterial(isCorrect: isCorrect)]
        )

        halo.name = "PulseHalo"
        halo.position = .zero

        /*
         IMPORTANTE:
         No agregamos CollisionComponent.
         No agregamos InputTargetComponent.
         Este halo NO debe poder recibir taps.
        */

        modelEntity.addChild(halo)

        halo.move(
            to: Transform(
                scale: SIMD3<Float>(repeating: 1.18),
                rotation: simd_quatf(),
                translation: .zero
            ),
            relativeTo: modelEntity,
            duration: 0.12,
            timingFunction: .easeOut
        )

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.14) {
            halo.removeFromParent()
        }
    }

    static func makeHaloMaterial(isCorrect: Bool) -> RealityKit.Material {
        let color: UIColor = isCorrect ? .systemGreen : .systemRed

        var material = UnlitMaterial(
            color: color.withAlphaComponent(0.18)
        )

        material.blending = .transparent(
            opacity: .init(floatLiteral: 0.22)
        )

        return material
    }

    static func estimatedRadius(for entity: ModelEntity) -> Float {
        let bounds = entity.visualBounds(relativeTo: entity)
        let extents = bounds.extents
        let maxAxis = max(extents.x, extents.y, extents.z)

        return maxAxis * 0.5
    }
}
