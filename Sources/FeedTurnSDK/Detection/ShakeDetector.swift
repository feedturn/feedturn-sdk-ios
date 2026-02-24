import CoreMotion

class ShakeDetector {
    private let motionManager = CMMotionManager()
    private let threshold: Double
    private let onShake: () -> Void

    init(threshold: Double = 2.5, onShake: @escaping () -> Void) {
        self.threshold = threshold
        self.onShake = onShake
    }

    func start() {
        guard motionManager.isAccelerometerAvailable else { return }
        motionManager.accelerometerUpdateInterval = 0.1
        motionManager.startAccelerometerUpdates(to: .main) { [weak self] data, _ in
            guard let self, let data else { return }
            let magnitude = sqrt(
                pow(data.acceleration.x, 2) +
                pow(data.acceleration.y, 2) +
                pow(data.acceleration.z, 2)
            )
            if magnitude > self.threshold {
                self.onShake()
            }
        }
    }

    func stop() {
        motionManager.stopAccelerometerUpdates()
    }
}
