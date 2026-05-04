import Foundation

protocol TargetSpawnSystemProtocol {
    func generateTargets(configuration: RoundConfiguration) -> [GameTarget]
}

