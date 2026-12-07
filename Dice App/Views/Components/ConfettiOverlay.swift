//
//  ConfettiOverlay.swift
//  Dice App
//
//  Created by Sachit Mittal on 07/12/26.
//

import SwiftUI

private struct ConfettiPiece: View {
    let color: Color
    let shape: Int
    let size: CGFloat
    let xPos: CGFloat
    let delay: Double
    let duration: Double
    let screenH: CGFloat

    @State private var yOffset: CGFloat = 0
    @State private var rotation: Double = 0
    @State private var opacity: Double = 0

    var body: some View {
        Group {
            switch shape {
            case 0:
                Circle()
                    .fill(color)
                    .frame(width: size, height: size)
            case 1:
                RoundedRectangle(cornerRadius: 2)
                    .fill(color)
                    .frame(width: size * 0.55, height: size * 1.3)
            default:
                ConfettiTriangle()
                    .fill(color)
                    .frame(width: size, height: size)
            }
        }
        .opacity(opacity)
        .rotationEffect(.degrees(rotation))
        .position(x: xPos, y: -size + yOffset)
        .onAppear {
            withAnimation(.easeIn(duration: 0.2).delay(delay)) {
                opacity = Double.random(in: 0.75...1.0)
            }
            withAnimation(.easeIn(duration: duration).delay(delay)) {
                yOffset = screenH + size * 2
            }
            withAnimation(.linear(duration: duration * 0.9).delay(delay)) {
                rotation = Double.random(in: -540...540)
            }
            withAnimation(
                .easeIn(duration: duration * 0.3)
                .delay(delay + duration * 0.65)
            ) {
                opacity = 0
            }
        }
    }
}

private struct ConfettiTriangle: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        p.closeSubpath()
        return p
    }
}

struct ConfettiOverlay: View {
    @Binding var isShowing: Bool

    private let colors: [Color] = [
        .yellow,
        Color(hue: 0.55, saturation: 1, brightness: 1),
        Color(hue: 0.75, saturation: 1, brightness: 1),
        Color(hue: 0.38, saturation: 1, brightness: 0.9),
        Color(hue: 0.08, saturation: 1, brightness: 1),
        Color(hue: 0.92, saturation: 1, brightness: 1),
        .white
    ]

    var body: some View {
        if isShowing {
            GeometryReader { geo in
                ZStack {
                    ForEach(0..<70, id: \.self) { i in
                        ConfettiPiece(
                            color:    colors[i % colors.count],
                            shape:    i % 3,
                            size:     CGFloat.random(in: 7...16),
                            xPos:     CGFloat.random(in: 10...(geo.size.width - 10)),
                            delay:    Double.random(in: 0...0.6),
                            duration: Double.random(in: 1.6...2.8),
                            screenH:  geo.size.height
                        )
                    }
                }
            }
            .ignoresSafeArea()
            .allowsHitTesting(false)
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 3.5) {
                    isShowing = false
                }
            }
        }
    }
}
