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
        GeometryReader { geo in
            ZStack {
                bgColor
                    .animation(.easeInOut(duration: 0.2), value: bgColor)
                
                DiceView(number: diceNumber)
                    .frame(width: geo.size.width, height: geo.size.height)
            }
        }
        .onChange(of: trigger) { _ in
            startFastColorBurst()
        }
    }
    
    func startFastColorBurst() {
        timer?.invalidate()
        
        // Haptic setup
        let haptic = UIImpactFeedbackGenerator(style: .medium)
        haptic.prepare()
        haptic.impactOccurred() // ← first buzz on tap
        
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            bgColor = randomColor()
            diceNumber = Int.random(in: 1...6)
            haptic.impactOccurred() // ← buzz every color change
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.80) {
            timer?.invalidate()
        }
    }
    
    func randomColor() -> Color {
        Color(
            hue: Double.random(in: 0...1),
            saturation: Double.random(in: 0.7...1),
            brightness: Double.random(in: 0.7...0.9)
        )
    }
}

#Preview {
    AutoColor(trigger: 1)
}
