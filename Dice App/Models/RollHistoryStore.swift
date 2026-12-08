//
//  RollHistoryStore.swift
//  Dice App
//
//  Created by Sachit Mittal on 08/12/26.
//

import Foundation
import Combine

final class RollHistoryStore: ObservableObject {
    static let shared = RollHistoryStore()

    @Published private(set) var entries: [RollEntry] = []

    private let key = "roll_history"
    private let maxEntries = 50

    private init() { load() }

    func add(_ entry: RollEntry) {
        entries.insert(entry, at: 0)
        if entries.count > maxEntries { entries = Array(entries.prefix(maxEntries)) }
        save()
    }

    func remove(_ entry: RollEntry) {
        entries.removeAll { $0.id == entry.id }
        save()
    }

    func clear() {
        entries = []
        save()
    }

    // MARK: - Stats

    var totalRolls: Int {
        entries.count
    }

    var luckyNumber: Int? {
        guard !entries.isEmpty else { return nil }
        let all = entries.flatMap { $0.values }
        let freq = Dictionary(grouping: all, by: { $0 }).mapValues { $0.count }
        return freq.max(by: { $0.value < $1.value })?.key
    }

    var highestTotal: Int? {
        entries.map { $0.total }.max()
    }

    var allSixesCount: Int {
        entries.filter { $0.allSixes }.count
    }

    var bestStreak: Int {
        guard !entries.isEmpty else { return 0 }
        var best = 0
        var current = 0
        for entry in entries.reversed() {
            if entry.allSixes {
                current += 1
                best = max(best, current)
            } else {
                current = 0
            }
        }
        return best
    }

    var numberFrequency: [Int: Int] {
        let all = entries.flatMap { $0.values }
        return Dictionary(grouping: all, by: { $0 }).mapValues { $0.count }
    }

    // MARK: - Persistence

    private func save() {
        if let data = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: key),
              let saved = try? JSONDecoder().decode([RollEntry].self, from: data)
        else { return }
        entries = saved
    }
}
