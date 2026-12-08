//
//  RollEntry.swift
//  Dice App
//
//  Created by Sachit Mittal on 08/12/26.
//

import Foundation

struct RollEntry: Identifiable, Codable {
    let id: UUID
    let date: Date
    let values: [Int]
    let allSixes: Bool

    init(values: [Int]) {
        self.id       = UUID()
        self.date     = Date()
        self.values   = values
        self.allSixes = values.allSatisfy { $0 == 6 }
    }

    var total: Int { values.reduce(0, +) }
}
