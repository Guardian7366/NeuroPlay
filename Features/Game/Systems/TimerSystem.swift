import Foundation

final class TimerSystem: TimerSystemProtocol {
    private var timer: Timer?
    private var remainingTime: TimeInterval = 0
    private var isRunning = false

    var onTick: ((TimeInterval) -> Void)?
    var onCompleted: (() -> Void)?

    func start(duration: TimeInterval) {
        stop()

        remainingTime = duration
        isRunning = true
        onTick?(remainingTime)

        timer = Timer.scheduledTimer(
            withTimeInterval: 0.1,
            repeats: true
        ) { [weak self] _ in
            self?.tick()
        }
    }

    func pause() {
        guard isRunning else { return }

        timer?.invalidate()
        timer = nil
        isRunning = false
    }

    func resume() {
        guard !isRunning, remainingTime > 0 else { return }

        isRunning = true

        timer = Timer.scheduledTimer(
            withTimeInterval: 0.1,
            repeats: true
        ) { [weak self] _ in
            self?.tick()
        }
    }

    func stop() {
        timer?.invalidate()
        timer = nil
        isRunning = false
    }

    private func tick() {
        remainingTime -= 0.1

        if remainingTime <= 0 {
            remainingTime = 0
            onTick?(remainingTime)
            onCompleted?()
            stop()
        } else {
            onTick?(remainingTime)
        }
    }
}

