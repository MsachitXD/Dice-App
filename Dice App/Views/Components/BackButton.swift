//
//  BackButton.swift
//  Dice App
//
//  Created by Sachit Mittal on 07/12/26.
//

import SwiftUI
import Combine

struct BackButton: View {
    @Environment(\.dismiss) private var dismiss
    @State private var diceNumber = 5
    @State private var isSpinning = false

    var body: some View {
        Button {
            guard !isSpinning else { return }
            isSpinning = true

            // spin + cycle die face
            withAnimation(.easeInOut(duration: 0.4)) {
                isSpinning = true
            }

            var count = 0
            Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) { t in
                DispatchQueue.main.async {
                    diceNumber = Int.random(in: 1...6)
                    count += 1
                    if count == 6 {
                        t.invalidate()
                        dismiss()
                    }
                }
            }
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "die.face.\(diceNumber)")
                    .font(.system(size: 25, weight: .bold))
                    .foregroundStyle(Color.neons[1])
                    .shadow(color: Color.neons[1], radius: isSpinning ? 14 : 6)
                    .rotationEffect(.degrees(isSpinning ? 360 : 0))
                    .animation(
                        isSpinning
                        ? .linear(duration: 0.5).repeatCount(1, autoreverses: false)
                        : .default,
                        value: isSpinning
                    )
                    .scaleEffect(isSpinning ? 1.2 : 1.0)
                    .animation(.easeInOut(duration: 0.2), value: isSpinning)

                Text("Back")
                    .font(.system(size: 20, weight: .bold, design: .monospaced))
                    .foregroundStyle(Color.neons[1])
                    .shadow(color: Color.neons[1], radius: 4)
            }
        }
        .disabled(isSpinning)
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        BackButton()
    }
}
