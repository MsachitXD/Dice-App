//
//  DiceModel.swift
//  Dice App
//
//  Created by Sachit Mittal on 07/12/26.
//

import SwiftUI

// MARK: - Model: one die's data
struct DiceModel: Identifiable {
    let id = UUID()
    var number: Int
    var color: Color

    static func random() -> DiceModel {
        DiceModel(number: Int.random(in: 1...6), color: .randomNeon())
    }
}

// MARK: - Pip positions (pure data, no SwiftUI views)
let pipLayouts: [Int: [(CGFloat, CGFloat)]] = [
    1: [(0.50, 0.50)],
    2: [(0.72, 0.28), (0.28, 0.72)],
    3: [(0.72, 0.28), (0.50, 0.50), (0.28, 0.72)],
    4: [(0.28, 0.28), (0.72, 0.28), (0.28, 0.72), (0.72, 0.72)],
    5: [(0.28, 0.28), (0.72, 0.28), (0.50, 0.50), (0.28, 0.72), (0.72, 0.72)],
    6: [(0.28, 0.28), (0.72, 0.28), (0.28, 0.50), (0.72, 0.50), (0.28, 0.72), (0.72, 0.72)],
]

// MARK: - Grid layout helper
func gridRows(for count: Int) -> [[Int]] {
    switch count {
    case 1: return [[1]]
    case 2: return [[2]]        // ← side by side, 1 row
    case 3: return [[2], [1]]
    case 4: return [[2], [2]]
    case 5: return [[2], [2], [1]]
    case 6: return [[2], [2], [2]]
    default: return [[1]]
    }
}

// MARK: - Neon color palette
extension Color {
    static let neons: [Color] = [
        Color(hue: 0.55, saturation: 1, brightness: 1),   // cyan
        Color(hue: 0.75, saturation: 1, brightness: 1),   // purple
        Color(hue: 0.38, saturation: 1, brightness: 0.9), // green
        Color(hue: 0.08, saturation: 1, brightness: 1),   // orange
        Color(hue: 0.92, saturation: 1, brightness: 1),   // pink
        Color(hue: 0.15, saturation: 1, brightness: 1),   // yellow
    ]
    static func randomNeon() -> Color { neons.randomElement()! }
}
