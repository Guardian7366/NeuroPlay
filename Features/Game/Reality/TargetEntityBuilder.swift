import RealityKit
import SwiftUI

enum TargetEntityBuilder {
    static func buildEntity(
        from target: GameTarget,
        configuration: DifficultyConfig,
        index: Int
    ) -> Entity {
        let radius = resolvedRadius(from: configuration)

        let mesh = MeshResource.generateSphere(radius: radius)

        let material = createGemMaterial(
            for: target.color,
            highContrast: configuration.highContrastEnabled
        )

        let entity = ModelEntity(mesh: mesh, materials: [material])

        entity.components.set(InputTargetComponent())

        entity.components.set(
            CollisionComponent(
                shapes: [.generateSphere(radius: radius * 1.85)]
            )
        )

        entity.components.set(
            TargetComponent(
                targetID: target.id,
                isCorrect: target.isCorrect
            )
        )

        entity.position = position(
            for: index,
            configuration: configuration
        )

        addGemHighlight(
            to: entity,
            radius: radius
        )

        return entity
    }

    private static func createGemMaterial(
        for color: TargetColor,
        highContrast: Bool
    ) -> RealityKit.Material {
        let tint = resolvedUIColor(
            for: color,
            highContrast: highContrast
        )

        var material = PhysicallyBasedMaterial()

        material.baseColor = .init(
            tint: tint
        )

        material.roughness = .init(floatLiteral: 0.18)
        material.metallic = .init(floatLiteral: 0.0)

        material.emissiveColor = .init(
            color: tint.withAlphaComponent(0.28)
        )

        return material
    }

    private static func resolvedUIColor(
        for color: TargetColor,
        highContrast: Bool
    ) -> UIColor {
        switch color {
        case .blue:
            return highContrast ? .cyan : UIColor(red: 0.05, green: 0.16, blue: 1.0, alpha: 1.0)

        case .green:
            return highContrast ? .systemGreen : UIColor(red: 0.0, green: 0.78, blue: 0.18, alpha: 1.0)

        case .yellow:
            return highContrast ? .systemYellow : UIColor(red: 0.95, green: 0.86, blue: 0.0, alpha: 1.0)

        case .red:
            return highContrast ? .systemRed : UIColor(red: 0.95, green: 0.02, blue: 0.02, alpha: 1.0)
        }
    }

    private static func addGemHighlight(
        to entity: ModelEntity,
        radius: Float
    ) {
        let highlightRadius = radius * 0.22

        let highlight = ModelEntity(
            mesh: .generateSphere(radius: highlightRadius),
            materials: [
                UnlitMaterial(color: UIColor.white.withAlphaComponent(0.85))
            ]
        )

        highlight.name = "GemHighlight"

        highlight.position = SIMD3<Float>(
            -radius * 0.32,
            radius * 0.34,
            radius * 0.74
        )

        /*
         Importante:
         No agregamos InputTargetComponent.
         No agregamos CollisionComponent.
         Este brillo NO puede capturar taps.
        */

        entity.addChild(highlight)
    }

    private static func resolvedRadius(from configuration: DifficultyConfig) -> Float {
        if configuration.targetScale >= 0.16 {
            return 0.037
        }

        return 0.031
    }

    private static func position(
        for index: Int,
        configuration: DifficultyConfig
    ) -> SIMD3<Float> {
        if configuration.targetScale >= 0.16 {
            return largeTargetPosition(for: index)
        }

        return normalTargetPosition(for: index)
    }

    private static func normalTargetPosition(for index: Int) -> SIMD3<Float> {
        let positions: [SIMD3<Float>] = [
            SIMD3<Float>(-0.110, 0.020, 0.0),
            SIMD3<Float>(0.000, 0.020, 0.0),
            SIMD3<Float>(0.110, 0.020, 0.0),

            SIMD3<Float>(-0.110, -0.095, 0.0),
            SIMD3<Float>(0.000, -0.095, 0.0),
            SIMD3<Float>(0.110, -0.095, 0.0)
        ]

        return positions[index % positions.count]
    }

    private static func largeTargetPosition(for index: Int) -> SIMD3<Float> {
        let positions: [SIMD3<Float>] = [
            SIMD3<Float>(-0.130, 0.020, 0.0),
            SIMD3<Float>(0.000, 0.020, 0.0),
            SIMD3<Float>(0.130, 0.020, 0.0),

            SIMD3<Float>(-0.130, -0.105, 0.0),
            SIMD3<Float>(0.000, -0.105, 0.0),
            SIMD3<Float>(0.130, -0.105, 0.0)
        ]

        return positions[index % positions.count]
    }
}
