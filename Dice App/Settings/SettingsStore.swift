//
//  SettingsStore.swift
//  Dice App
//
//  Created by Sachit Mittal on 08/12/26.
//

import SwiftUI
import Combine

final class SettingsStore: ObservableObject {
    static let shared = SettingsStore()

    @AppStorage("sound_enabled")    var soundEnabled:    Bool = true
    @AppStorage("haptics_enabled")  var hapticsEnabled:  Bool = true
    @AppStorage("confetti_enabled") var confettiEnabled: Bool = true

    private init() {}
}
