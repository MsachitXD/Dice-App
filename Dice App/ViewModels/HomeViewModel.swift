//
//  HomeViewModel.swift
//  Dice App
//
//  Created by Sachit Mittal on 07/12/26.
//

import SwiftUI
import Combine

// MARK: - ViewModel for Home screen
final class HomeViewModel: ObservableObject {
    @Published var diceCount: Int = 1

    // Returns the neon color for a given dice count button
    func neonColor(for n: Int) -> Color {
        Color.neons[(n - 1) % Color.neons.count]
    }
}
