import RealityKit

enum SpatialSceneBuilder {
    static func buildScene(
        targets: [GameTarget],
        configuration: DifficultyConfig
    ) -> Entity {
        let root = Entity()

        for (index, target) in targets.enumerated() {
            let entity = TargetEntityBuilder.buildEntity(
                from: target,
                configuration: configuration,
                index: index
            )

            root.addChild(entity)
        }

        return root
    }
}

