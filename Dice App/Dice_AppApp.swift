//
//  Dice_AppApp.swift
//  Dice App
//
//  Created by Sachit Mittal on 17/04/26.
//

import SwiftUI

@main
struct Dice_AppApp: App {
    @State private var showLaunch = true

    var body: some Scene {
        WindowGroup {
            ZStack {
                HomeView()

                if showLaunch {
                    LaunchScreenView()
                        .transition(.opacity)
                        .zIndex(1)
                        .onAppear {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                                withAnimation(.easeOut(duration: 0.5)) {
                                    showLaunch = false
                                }
                            }
                        }
                }
            }
        }
    }
}
