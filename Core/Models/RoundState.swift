import Foundation

struct RoundState: Identifiable, Equatable {
    let id: UUID
    let roundIndex: Int
    let targets: [GameTarget]
    let startedAt: Date

    init(
        id: UUID = UUID(),
        roundIndex: Int,
        targets: [GameTarget],
        startedAt: Date = Date()
    ) {
        self.id = id
        self.roundIndex = roundIndex
        self.targets = targets
        self.startedAt = startedAt
    }
}

