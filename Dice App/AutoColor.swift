//
//  AutoColor.swift
//  Dice App
//
//  Created by Sachit Mittal on 17/04/26.
//

import SwiftUI

struct AutoColor: View {
    @State private var bgColor: Color = .red
    @State private var timer: Timer? = nil
    @State private var diceNumber: Int = 1
    
    var trigger: Int
    
    var body: some View {
        ZStack {
            bgColor
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 0.2), value: bgColor)
            
            DiceView(number: diceNumber)
        }
        .onChange(of: trigger) { _ in   // 👈 listen here
            startFastColorBurst()
        }
    }
    
    func startFastColorBurst() {
        timer?.invalidate()
        
        // Fast color change (every 0.1 sec)
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            bgColor = randomColor()
            diceNumber = Int.random(in: 1...6)
        }
        
        // Stop after 2 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.80) {
            timer?.invalidate()
        }
    }
    
    func randomColor() -> Color {
        Color(
            hue: Double.random(in: 0...1),        // full color wheel
            saturation: Double.random(in: 0.7...1), // strong color (no grey)
            brightness: Double.random(in: 0.7...0.9) // not too dark, not too bright
        )
    }
}

#Preview {
    AutoColor(trigger: 1)
}
