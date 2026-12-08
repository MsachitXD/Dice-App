//
//  RollHistoryStore.swift
//  Dice App
//
//  Created by Sachit Mittal on 08/12/26.
//

//
//  RollHistoryStore.swift
//  Dice App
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
