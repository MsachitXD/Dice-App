//
//  HomeView.swift
//  Dice App
//
//  Created by Sachit Mittal on 07/12/26.
//

import SwiftUI
import Combine

struct HomeView: View {
    @StateObject private var vm = HomeViewModel()
    @State private var path: [Int] = []

    var body: some View {
        NavigationStack(path: $path) {
            ZStack {
                Color.black.ignoresSafeArea()
                NeonGrid()

                VStack(spacing: 48) {
                    Spacer()

                    // ── Title ──
                    VStack(spacing: 4) {
                        Text("Dicey")
                            .font(.system(size: 72, weight: .black, design: .monospaced))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [Color.neons[0], Color.neons[1]],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        Text("roll the odds")
                            .font(.system(size: 14, weight: .medium, design: .monospaced))
                            .foregroundStyle(.white.opacity(0.35))
                            .tracking(3)
                    }
                    .shadow(color: Color.neons[0].opacity(0.5), radius: 24)

                    // ── Dice Count Picker ──
                    VStack(spacing: 20) {
                        Text("how many dice?")
                            .font(.system(size: 13, weight: .medium, design: .monospaced))
                            .foregroundStyle(.white.opacity(0.3))
                            .tracking(2)

                        // Row 1: 1 2 3
                        HStack(spacing: 16) {
                            ForEach(1...3, id: \.self) { n in
                                DiceCountButton(
                                    count: n,
                                    isSelected: vm.diceCount == n
                                ) { vm.diceCount = n }
                            }
                        }
                        // Row 2: 4 5 6
                        HStack(spacing: 16) {
                            ForEach(4...6, id: \.self) { n in
                                DiceCountButton(
                                    count: n,
                                    isSelected: vm.diceCount == n
                                ) { vm.diceCount = n }
                            }
                        }
                    }

                    // ── Roll Button ──
                    Button {
                        path.append(vm.diceCount)
                    } label: {
                        Text("ROLL")
                            .font(.system(size: 18, weight: .black, design: .monospaced))
                            .tracking(4)
                            .foregroundStyle(.black)
                            .frame(width: 200, height: 56)
                            .background(
                                LinearGradient(
                                    colors: [Color.neons[0], Color.neons[1]],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            .shadow(color: Color.neons[0].opacity(0.6), radius: 20)
                    }

                    Spacer()
                }
                .padding(.horizontal, 32)
            }
            .navigationDestination(for: Int.self) { count in
                DiceScreen(diceCount: count)
            }
        }
    }
}

// ── Mini DiceView Button ──
struct DiceCountButton: View {
    let count: Int
    let isSelected: Bool
    let action: () -> Void

    @State private var pulsing = false

    var color: Color { Color.neons[(count - 1) % Color.neons.count] }

    var body: some View {
        Button(action: action) {
            ZStack {
                // background
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.black)
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .strokeBorder(
                                color,
                                lineWidth: isSelected ? 2.5 : 1
                            )
                    )
                    .shadow(
                        color: color.opacity(isSelected ? 0.8 : 0.2),
                        radius: isSelected ? (pulsing ? 18 : 10) : 4
                    )

                // mini pip pattern
                GeometryReader { geo in
                    let w = geo.size.width
                    let h = geo.size.height
                    let pipSize = min(w, h) * 0.14
                    let pips = pipLayouts[count] ?? []

                    ForEach(pips.indices, id: \.self) { i in
                        Circle()
                            .fill(color)
                            .frame(width: pipSize, height: pipSize)
                            .shadow(color: color, radius: isSelected ? 4 : 2)
                            .position(
                                x: w * pips[i].0,
                                y: h * pips[i].1
                            )
                    }
                }
                .padding(10)

                // number label bottom right
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Text("\(count)")
                            .font(.system(size: 11, weight: .bold, design: .monospaced))
                            .foregroundStyle(color.opacity(isSelected ? 0.7 : 0.3))
                            .padding(6)
                    }
                }
            }
            .frame(width: 90, height: 90)
            .scaleEffect(isSelected ? 1.08 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.5), value: isSelected)
        }
        .buttonStyle(.plain)
        .onChange(of: isSelected) {
            if isSelected {
                pulsing = false
                withAnimation(
                    .easeInOut(duration: 0.9).repeatForever(autoreverses: true)
                ) { pulsing = true }
            } else {
                pulsing = false
            }
        }
        .onAppear {
            if isSelected {
                withAnimation(
                    .easeInOut(duration: 0.9).repeatForever(autoreverses: true)
                ) { pulsing = true }
            }
        }
    }
}

#Preview {
    HomeView()
}


