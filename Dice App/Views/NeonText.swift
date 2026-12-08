//
//  NeonText.swift
//  Dice App
//
//  Created by Sachit Mittal on 08/12/26.
//

import SwiftUI

struct NeonText<Content: View>: View {
    let content: () -> Content
    var color: Color = .white
    var glowRadius: CGFloat = 6
    var pulseSpeed: Double = 2.0

    @State private var pulsing = false

    init(
        color: Color = .white,
        glowRadius: CGFloat = 6,
        pulseSpeed: Double = 2.0,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.color = color
        self.glowRadius = glowRadius
        self.pulseSpeed = pulseSpeed
        self.content = content
    }

    var body: some View {
        content()
            .foregroundStyle(color)
            // layered glow — outer soft + inner tight
            .shadow(color: color.opacity(pulsing ? 0.9 : 0.4), radius: pulsing ? glowRadius : glowRadius * 0.5)
            .shadow(color: color.opacity(pulsing ? 0.6 : 0.2), radius: pulsing ? glowRadius * 2 : glowRadius)
            .onAppear {
                withAnimation(
                    .easeInOut(duration: pulseSpeed)
                    .repeatForever(autoreverses: true)
                ) {
                    pulsing = true
                }
            }
    }
}
