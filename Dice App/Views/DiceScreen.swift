//
//  DiceScreen.swift
//  Dice App
//
//  Created by Sachit Mittal on 07/12/26.
//

import SwiftUI
import Combine

struct DiceScreen: View {
    let diceCount: Int
    @Environment(\.dismiss) private var dismiss
    @StateObject private var vm    = DiceScreenViewModel()
    @StateObject private var shake = ShakeDetector()
    @ObservedObject private var settings = SettingsStore.shared

    var body: some View {
        let rows = gridRows(for: diceCount)

        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    BackButton()
                    Spacer()
                    Text("\(diceCount) DICE")
                        .font(.custom("SpaceGrotesk-Bold", size: 14))
                        .tracking(2)
                        .foregroundStyle(.white.opacity(0.6))
                    Spacer()
                    BackButton().opacity(0)
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 12)

                VStack(spacing: 16) {
                    ForEach(rows.indices, id: \.self) { r in
                        HStack(spacing: 16) {
                            ForEach(0..<rows[r][0], id: \.self) { col in
                                let index = flatIndex(row: r, col: col, rows: rows)
                                if index < vm.dice.count {
                                    let locked = vm.lockedIndices.contains(index)
                                    let landed = vm.landedIndices.contains(index)
                                    DiceView(
                                        number: vm.dice[index].number,
                                        color:  vm.dice[index].color,
                                        isLocked: locked
                                    )
                                    .frame(width: 140, height: 140)
                                    .scaleEffect(
                                        landed && !vm.isRolling ? 1.0 :
                                        vm.isRolling && !locked ? 0.85 : 1.0
                                    )
                                    .rotationEffect(
                                        .degrees(vm.rotations.indices.contains(index)
                                                 ? vm.rotations[index] : 0)
                                    )
                                    .offset(
                                        vm.offsets.indices.contains(index)
                                        ? vm.offsets[index] : .zero
                                    )
                                    .animation(
                                        vm.isRolling && !locked
                                        ? .easeInOut(duration: 0.08)
                                        : .spring(response: 0.4, dampingFraction: 0.5),
                                        value: vm.rotations.indices.contains(index)
                                               ? vm.rotations[index] : 0
                                    )
                                    .animation(
                                        .spring(response: 0.3, dampingFraction: 0.4),
                                        value: landed
                                    )
                                    .onTapGesture {
                                        if settings.hapticsEnabled { HapticsManager.impact(.light) }
                                        vm.toggleLock(index: index)
                                    }
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 24)
                .frame(maxHeight: .infinity)

                VStack(spacing: 6) {
                    ShakeHint()
                    Text("tap to lock · shake to roll")
                        .font(.custom("SpaceGrotesk-Medium", size: 12))
                        .foregroundStyle(.white.opacity(0.25))
                }
                .padding(.bottom, 32)
            }

            if vm.showConfetti && settings.confettiEnabled {
                VStack {
                    Text("🎲 ALL SIXES! 🎲")
                        .font(.system(size: 22, weight: .black, design: .rounded))
                        .foregroundStyle(.yellow)
                        .shadow(color: .yellow, radius: 20)
                        .padding(.vertical, 12)
                        .padding(.horizontal, 24)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(.black.opacity(0.85))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .strokeBorder(.yellow.opacity(0.8), lineWidth: 2)
                                )
                        )
                        .transition(.scale(scale: 0.5).combined(with: .opacity))
                    Spacer()
                }
                .padding(.top, 110)
                .animation(.spring(response: 0.4, dampingFraction: 0.6), value: vm.showConfetti)
                .allowsHitTesting(false)
            }

            if settings.confettiEnabled {
                ConfettiOverlay(isShowing: $vm.showConfetti)
            }
        }
        .navigationBarBackButtonHidden()
        .toolbar(.hidden, for: .navigationBar)
        .onAppear    { vm.setup(count: diceCount); shake.start() }
        .onDisappear { shake.stop() }
        .onChange(of: shake.shakeCount) { vm.roll() }
        .gesture(
            DragGesture()
                .onEnded { v in
                    if v.translation.width > 80 { dismiss() }
                }
        )
    }

    private func flatIndex(row: Int, col: Int, rows: [[Int]]) -> Int {
        var idx = 0
        for r in 0..<row { idx += rows[r][0] }
        return idx + col
    }
}

#Preview {
    NavigationStack {
        DiceScreen(diceCount: 1)
    }
}
