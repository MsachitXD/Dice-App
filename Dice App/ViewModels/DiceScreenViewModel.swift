//
//  DiceScreenViewModel.swift
//  Dice App
//
//  Created by Sachit Mittal on 07/12/26.
//

import SwiftUI
import Combine
import AudioToolbox

final class DiceScreenViewModel: ObservableObject {
    @Published var dice: [DiceModel] = []
    @Published var isRolling = false
    @Published var rotations: [Double] = []
    @Published var offsets: [CGSize] = []
    @Published var lockedIndices: Set<Int> = []
    @Published var showConfetti = false
    @Published var landedIndices: Set<Int> = []

    private var timer: Timer?
    private var ticks = 0
    private var finalValues: [Int: DiceModel] = [:]
    private var settings: SettingsStore = .shared

    func setup(count: Int) {
        dice          = (0..<count).map { _ in .random() }
        rotations     = Array(repeating: 0, count: count)
        offsets       = Array(repeating: .zero, count: count)
        lockedIndices = []
        landedIndices = []
        showConfetti  = false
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
        showConfetti = false
        landedIndices = []
        ticks = 0
        finalValues = [:]

        if settings.hapticsEnabled { HapticsManager.impact(.heavy) }
        if settings.soundEnabled   { SoundManager.playRoll() }

        for i in targets { finalValues[i] = .random() }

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
                if !self.lockedIndices.contains(i) { self.dice[i] = .random() }
            }
            if self.settings.hapticsEnabled { HapticsManager.impact(.medium) }
            if self.settings.soundEnabled   { SoundManager.playTick() }
            self.ticks += 1

            if self.ticks == 10 {
                t.invalidate()

                for (slot, i) in targets.enumerated() {
                    let delay = Double(slot) * 0.18
                    DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                        if let final_ = self.finalValues[i] { self.dice[i] = final_ }
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                            self.rotations[i] = 0
                            self.offsets[i] = .zero
                        }
                        self.landedIndices.insert(i)
                        if self.settings.soundEnabled   { SoundManager.playLand() }
                        if self.settings.hapticsEnabled { HapticsManager.impact(.rigid) }

                        if slot == targets.count - 1 {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                                self.isRolling = false
                                if self.settings.hapticsEnabled { HapticsManager.notify(.success) }

                                let entry = RollEntry(values: self.dice.map { $0.number })
                                RollHistoryStore.shared.add(entry)

                                if self.dice.allSatisfy({ $0.number == 6 }) {
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                                        self.showConfetti = true
                                        if self.settings.soundEnabled   { SoundManager.playWin() }
                                        if self.settings.hapticsEnabled {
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
                }
            }
        }
    }
}

// MARK: - Sound Manager
enum SoundManager {
    static func playTick() { AudioServicesPlaySystemSound(1157) }
    static func playRoll() { AudioServicesPlaySystemSound(1521) }
    static func playLand() { AudioServicesPlaySystemSound(1104) }
    static func playWin()  { AudioServicesPlaySystemSound(1025) }
}

// MARK: - Haptics Manager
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
