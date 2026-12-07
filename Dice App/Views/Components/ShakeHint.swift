//
//  ShakeHint.swift
//  Dice App
//
//  Created by Sachit Mittal on 07/12/26.
//

import SwiftUI
import Combine

// MARK: - Pulsing "shake to roll" hint
struct ShakeHint: View {
    @State private var opacity = 1.0

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "iphone.gen3.radiowaves.left.and.right")
                .font(.system(size: 16))
            Text("Shake to roll")
                .font(.system(size: 15, weight: .medium, design: .rounded))
        }
        .foregroundStyle(.white.opacity(0.45))
        .opacity(opacity)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.2).repeatForever(autoreverses: true)) {
                opacity = 0.15
            }
        }
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        ShakeHint()
    }
}
