//
//  DiceScreenViewModel.swift
//  Dice App
//
//  Created by Sachit Mittal on 07/12/26.
//

import SwiftUI
import Combine

final class DiceScreenViewModel: ObservableObject {
    @Published var dice: [DiceModel] = []
    @Published var isRolling = false
    @Published var rotations: [Double] = []
    @Published var offsets: [CGSize] = []
    @Published var lockedIndices: Set<Int> = []
    @Published var showConfetti = false            // ← NEW

    private var timer: Timer?
    private var ticks = 0

    func setup(count: Int) {
        dice          = (0..<count).map { _ in .random() }
        rotations     = Array(repeating: 0, count: count)
        offsets       = Array(repeating: .zero, count: count)
        lockedIndices = []
        showConfetti  = false                      // ← NEW
    }

    func toggleLock(index: Int) {
        if lockedIndices.contains(index) {
            lockedIndices.remove(index)
        } else {
            lockedIndices.insert(index)
        }
    }

    func roll() {
        guard !isRolling else { return }
        let targets = dice.indices.filter { !lockedIndices.contains($0) }
        guard !targets.isEmpty else { return }

        isRolling = true
        showConfetti = false                       // ← NEW
        ticks = 0
        HapticsManager.impact(.heavy)

        for i in targets {
            rotations[i] = Double.random(in: 180...360)
            offsets[i]   = CGSize(width: Double.random(in: -8...8),
                                  height: Double.random(in: -8...8))
        }

        timer = Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) { [weak self] t in
            guard let self else { return }
            for i in targets {
                self.rotations[i] += Double.random(in: 60...120)
                self.offsets[i] = CGSize(width: Double.random(in: -6...6),
                                         height: Double.random(in: -6...6))
            }
            for i in self.dice.indices {
                if !self.lockedIndices.contains(i) {
                    self.dice[i] = .random()
                }
            }
            HapticsManager.impact(.medium)
            self.ticks += 1
            if self.ticks == 10 {
                t.invalidate()
                for i in targets {
                    self.rotations[i] = 0
                    self.offsets[i]   = .zero
                }
                self.isRolling = false
                HapticsManager.notify(.success)

                // ← NEW: check all sixes
                if self.dice.allSatisfy({ $0.number == 6 }) {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                        self.showConfetti = true
                        HapticsManager.notify(.success)
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            HapticsManager.notify(.success)
                        }
                    }
                }
            }
        }
    }
}

enum HapticsManager {
    static func impact(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let g = UIImpactFeedbackGenerator(style: style)
        g.prepare()
        g.impactOccurred()
    }
    static func notify(_ type: UINotificationFeedbackGenerator.FeedbackType) {
        UINotificationFeedbackGenerator().notificationOccurred(type)
    }
}
