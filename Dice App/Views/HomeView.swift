//
//  HomeView.swift
//  Dice App
//
//  Created by Sachit Mittal on 07/12/26.
//

import SwiftUI
import Combine

enum AppRoute: Hashable {
    case diceScreen(Int)
    case rollHistory
    case settings
    case stats
}

struct HomeView: View {
    @StateObject private var vm = HomeViewModel()
    @ObservedObject private var settings = SettingsStore.shared
    @State private var path: [AppRoute] = []
    @State private var titleGlow = false
    @State private var rollPressed = false

    var selectedColor: Color { Color.neons[(vm.diceCount - 1) % Color.neons.count] }

    var body: some View {
        NavigationStack(path: $path) {
            ZStack {
                Color.black.ignoresSafeArea()
                NeonGrid()

                GeometryReader { geo in
                    FloatingDiceBackground(
                        screenWidth: geo.size.width,
                        screenHeight: geo.size.height
                    )
                }
                .ignoresSafeArea()

                VStack(spacing: 32) {
                    HStack {
                        Spacer()
                        Button {
                            if settings.hapticsEnabled { HapticsManager.impact(.light) }
                            path.append(.settings)
                        } label: {
                            Image(systemName: "gearshape.fill")
                                .font(.system(size: 20))
                                .foregroundStyle(.white.opacity(0.4))
                        }
                        .padding(.trailing, 28)
                        .padding(.top, 8)
                    }

                    Spacer()

                    VStack(spacing: 4) {
                        Text("Dicey")
                            .font(.custom("Orbitron-Black", size: 64))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [Color.neons[0], Color.neons[1]],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .shadow(color: Color.neons[0].opacity(titleGlow ? 0.9 : 0.3), radius: titleGlow ? 36 : 12)
                            .shadow(color: Color.neons[1].opacity(titleGlow ? 0.6 : 0.1), radius: titleGlow ? 24 : 6)
                            .scaleEffect(titleGlow ? 1.03 : 1.0)
                            .onAppear {
                                withAnimation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true)) {
                                    titleGlow = true
                                }
                            }

                        Text("roll the odds")
                            .font(.custom("SpaceGrotesk-Medium", size: 14))
                            .foregroundStyle(.white.opacity(0.35))
                            .tracking(3)
                    }

                    VStack(spacing: 14) {
                        Text("how many dice?")
                            .font(.custom("SpaceGrotesk-Medium", size: 13))
                            .foregroundStyle(.white.opacity(0.3))
                            .tracking(2)

                        HStack(spacing: 14) {
                            ForEach(1...3, id: \.self) { n in
                                DiceCountButton(count: n, isSelected: vm.diceCount == n) { vm.diceCount = n }
                            }
                        }
                        HStack(spacing: 14) {
                            ForEach(4...6, id: \.self) { n in
                                DiceCountButton(count: n, isSelected: vm.diceCount == n) { vm.diceCount = n }
                            }
                        }
                    }

                    Button {
                        withAnimation(.spring(response: 0.15, dampingFraction: 0.5)) { rollPressed = true }
                        if settings.hapticsEnabled { HapticsManager.impact(.medium) }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) { rollPressed = false }
                            path.append(.diceScreen(vm.diceCount))
                        }
                    } label: {
                        Text("ROLL")
                            .font(.custom("BebasNeue-Regular", size: 24))
                            .tracking(6)
                            .foregroundStyle(.black)
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(selectedColor)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            .shadow(color: selectedColor.opacity(rollPressed ? 1.0 : 0.7), radius: rollPressed ? 32 : 20)
                            .scaleEffect(rollPressed ? 0.94 : 1.0)
                            .animation(.easeInOut(duration: 0.3), value: vm.diceCount)
                    }
                    .padding(.horizontal, 32)

                    // 🔄 history + stats side by side
                    HStack(spacing: 24) {
                        Button {
                            if settings.hapticsEnabled { HapticsManager.impact(.light) }
                            path.append(.rollHistory)
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: "clock.arrow.circlepath")
                                Text("HISTORY")
                                    .font(.custom("SpaceGrotesk-Bold", size: 12))
                                    .tracking(2)
                            }
                            .foregroundStyle(.white.opacity(0.35))
                        }

                        Text("·")
                            .foregroundStyle(.white.opacity(0.2))

                        Button {
                            if settings.hapticsEnabled { HapticsManager.impact(.light) }
                            path.append(.stats)
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: "chart.bar.fill")
                                Text("STATS")
                                    .font(.custom("SpaceGrotesk-Bold", size: 12))
                                    .tracking(2)
                            }
                            .foregroundStyle(.white.opacity(0.35))
                        }
                    }

                    Spacer()
                }
            }
            .navigationDestination(for: AppRoute.self) { route in
                switch route {
                case .diceScreen(let count):
                    DiceScreen(diceCount: count)
                case .rollHistory:
                    RollHistoryView()
                case .settings:
                    SettingsView()
                case .stats:
                    StatsView()
                }
            }
        }
    }
}

struct DiceCountButton: View {
    let count: Int
    let isSelected: Bool
    let action: () -> Void

    @State private var pulsing = false
    var color: Color { Color.neons[(count - 1) % Color.neons.count] }

    var body: some View {
        Button(action: action) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.black)
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .strokeBorder(color, lineWidth: isSelected ? 2.5 : 1)
                    )
                    .shadow(
                        color: color.opacity(isSelected ? (pulsing ? 1.0 : 0.6) : 0.15),
                        radius: isSelected ? (pulsing ? 24 : 12) : 4
                    )

                GeometryReader { geo in
                    let w = geo.size.width
                    let h = geo.size.height
                    let pipSize = min(w, h) * 0.14
                    let pips = pipLayouts[count] ?? []

                    ForEach(pips.indices, id: \.self) { i in
                        Circle()
                            .fill(color)
                            .frame(width: pipSize, height: pipSize)
                            .shadow(color: color, radius: isSelected ? 6 : 2)
                            .position(x: w * pips[i].0, y: h * pips[i].1)
                    }
                }
                .padding(10)

                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Text("\(count)")
                            .font(.custom("Orbitron-Bold", size: 11))
                            .foregroundStyle(color.opacity(isSelected ? 0.7 : 0.3))
                            .padding(6)
                    }
                }
            }
            .frame(width: 95, height: 95)
            .scaleEffect(isSelected ? 1.08 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.5), value: isSelected)
            .animation(.easeInOut(duration: 0.9), value: pulsing)
        }
        .buttonStyle(.plain)
        .onChange(of: isSelected) {
            if isSelected {
                pulsing = false
                withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) { pulsing = true }
            } else {
                pulsing = false
            }
        }
        .onAppear {
            if isSelected {
                withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) { pulsing = true }
            }
        }
    }
}

struct FloatingDice: View {
    @State private var offset: CGFloat = 0
    @State private var opacity: Double = 0

    let xPos: CGFloat
    let size: CGFloat
    let duration: Double
    let faceNumber: Int
    let color: Color
    let screenHeight: CGFloat

    var body: some View {
        Image(systemName: "die.face.\(faceNumber)")
            .font(.system(size: size, weight: .thin))
            .foregroundStyle(color)
            .opacity(opacity)
            .offset(y: offset)
            .position(x: xPos, y: screenHeight + size)
            .onAppear {
                let delay = Double.random(in: 0...3)
                DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                    withAnimation(.linear(duration: duration).repeatForever(autoreverses: false)) {
                        offset = -(screenHeight + size * 2)
                    }
                    withAnimation(.easeIn(duration: 0.8)) {
                        opacity = Double.random(in: 0.10...0.22)
                    }
                }
            }
    }
}

struct FloatingDiceBackground: View {
    let screenWidth: CGFloat
    let screenHeight: CGFloat

    let diceItems: [(x: CGFloat, size: CGFloat, duration: Double, face: Int, colorIndex: Int)] = {
        (0..<15).map { _ in
            (
                x: CGFloat.random(in: 20...350),
                size: CGFloat.random(in: 16...40),
                duration: Double.random(in: 5...10),
                face: Int.random(in: 1...6),
                colorIndex: Int.random(in: 0...5)
            )
        }
    }()

    var body: some View {
        ZStack {
            ForEach(diceItems.indices, id: \.self) { i in
                let d = diceItems[i]
                FloatingDice(
                    xPos: d.x,
                    size: d.size,
                    duration: d.duration,
                    faceNumber: d.face,
                    color: Color.neons[d.colorIndex],
                    screenHeight: screenHeight
                )
            }
        }
    }
}

#Preview { HomeView() }
