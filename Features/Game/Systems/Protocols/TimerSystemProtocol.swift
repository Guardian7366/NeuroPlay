import Foundation

protocol TimerSystemProtocol {
    var onTick: ((TimeInterval) -> Void)? { get set }
    var onCompleted: (() -> Void)? { get set }

    func start(duration: TimeInterval)
    func pause()
    func resume()
    func stop()
}

