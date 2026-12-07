//
//  ShakeDetector.swift
//  Dice App
//
//  Created by Sachit Mittal on 07/12/26.
//

import CoreMotion
import Foundation
import Combine

// MARK: - Shake detector using accelerometer
class ShakeDetector: ObservableObject {
    @Published var shakeCount = 0

    private let motion = CMMotionManager()
    private var lastShake = Date()

    func start() {
        guard motion.isAccelerometerAvailable else { return }
        motion.accelerometerUpdateInterval = 0.1
        motion.startAccelerometerUpdates(to: .main) { [weak self] data, _ in
            guard let self, let data else { return }
            let a = data.acceleration
            let force = sqrt(a.x * a.x + a.y * a.y + a.z * a.z)
            let now = Date()
            if force > 2.2, now.timeIntervalSince(self.lastShake) > 0.6 {
                self.lastShake = now
                self.shakeCount += 1
            }
        }
    }

    func stop() {
        motion.stopAccelerometerUpdates()
    }
}
