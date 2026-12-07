//
//  LaunchScreen.swift
//  Dice App
//
//  Created by Sachit Mittal on 07/12/26.
//

import SwiftUI

struct LaunchScreenView: View {
    @State private var dieScale: CGFloat = 0.0
    @State private var dieRotation: Double = -180
    @State private var dieOpacity: Double = 0
    @State private var glowRadius: CGFloat = 10
    @State private var glowOpacity: Double = 0.3
    @State private var titleOffset: CGFloat = 60
    @State private var titleOpacity: Double = 0
    @State private var taglineOpacity: Double = 0
    @State private var taglineOffset: CGFloat = 20
    @State private var ringScale: CGFloat = 0.3
    @State private var ringOpacity: Double = 0.8
    @State private var pulsing = false
    @State private var particlesVisible = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            // Explosion ring behind die
            Circle()
                .strokeBorder(
                    LinearGradient(
                        colors: [Color.neons[0], Color.neons[1], .clear],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 2
                )
                .frame(width: 220, height: 220)
                .scaleEffect(ringScale)
                .opacity(ringOpacity)
                .blur(radius: 2)

            // Outer glow blob
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            Color.neons[0].opacity(pulsing ? 0.25 : 0.1),
                            Color.neons[1].opacity(pulsing ? 0.15 : 0.05),
                            .clear
                        ],
                        center: .center,
                        startRadius: 10,
                        endRadius: 140
                    )
                )
                .frame(width: 300, height: 300)
                .scaleEffect(pulsing ? 1.15 : 1.0)
                .blur(radius: 8)

            // Spark particles
            if particlesVisible {
                ForEach(0..<8, id: \.self) { i in
                    SparkParticle(index: i)
                }
            }

            VStack(spacing: 20) {
                // Die icon with glow
                ZStack {
                    Image(systemName: "die.face.6")
                        .font(.system(size: 96, weight: .thin))
                        .foregroundStyle(Color.neons[0].opacity(0.3))
                        .blur(radius: 16)
                        .scaleEffect(dieScale * 1.1)

                    Image(systemName: "die.face.6")
                        .font(.system(size: 96, weight: .thin))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color.neons[0], Color.neons[1]],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .shadow(color: Color.neons[0].opacity(glowOpacity), radius: glowRadius)
                        .shadow(color: Color.neons[1].opacity(glowOpacity * 0.6), radius: glowRadius * 0.6)
                        .scaleEffect(dieScale)
                        .rotationEffect(.degrees(dieRotation))
                        .opacity(dieOpacity)
                }

                // Title
                Text("Dicey")
                    .font(.custom("Orbitron-Black", size: 52))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.neons[0], Color.neons[1]],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .shadow(color: Color.neons[0].opacity(0.8), radius: 20)
                    .shadow(color: Color.neons[1].opacity(0.4), radius: 10)
                    .offset(y: titleOffset)
                    .opacity(titleOpacity)

                // Tagline
                Text("roll the odds")
                    .font(.custom("SpaceGrotesk-Medium", size: 15))
                    .foregroundStyle(.white.opacity(0.45))
                    .tracking(5)
                    .offset(y: taglineOffset)
                    .opacity(taglineOpacity)
            }
        }
        .onAppear { runAnimation() }
    }

    private func runAnimation() {
        withAnimation(.spring(response: 0.55, dampingFraction: 0.55)) {
            dieScale = 1.15
            dieRotation = 20
            dieOpacity = 1.0
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.5)) {
                dieScale = 1.0
                dieRotation = 0
            }
        }
        withAnimation(.easeOut(duration: 0.6)) {
            ringScale = 1.8
            ringOpacity = 0
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            withAnimation(.easeOut(duration: 0.4)) {
                glowRadius = 50
                glowOpacity = 1.0
            }
            withAnimation(.easeIn(duration: 0.5).delay(0.3)) {
                glowRadius = 24
                glowOpacity = 0.6
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            particlesVisible = true
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.65)) {
                titleOffset = 0
                titleOpacity = 1.0
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.55) {
            withAnimation(.easeOut(duration: 0.4)) {
                taglineOffset = 0
                taglineOpacity = 1.0
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            withAnimation(.easeInOut(duration: 1.6).repeatForever(autoreverses: true)) {
                pulsing = true
            }
        }
    }
}

private struct SparkParticle: View {
    let index: Int
    @State private var offset: CGSize = .zero
    @State private var opacity: Double = 0

    private let angle: Double
    private let distance: CGFloat
    private let color: Color

    init(index: Int) {
        self.index = index
        self.angle = Double(index) * 45.0
        self.distance = CGFloat.random(in: 60...110)
        self.color = Color.neons[index % Color.neons.count]
    }

    var body: some View {
        Circle()
            .fill(color)
            .frame(width: 5, height: 5)
            .shadow(color: color, radius: 4)
            .offset(offset)
            .opacity(opacity)
            .onAppear {
                let rad = angle * .pi / 180
                withAnimation(.easeOut(duration: 0.5)) {
                    offset = CGSize(
                        width: cos(rad) * distance,
                        height: sin(rad) * distance
                    )
                    opacity = 1.0
                }
                withAnimation(.easeIn(duration: 0.3).delay(0.3)) {
                    opacity = 0
                }
            }
    }
}

#Preview { LaunchScreenView() }
