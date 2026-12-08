//
//  StatsView.swift
//  Dice App
//
//  Created by Sachit Mittal on 08/12/26.
//

import SwiftUI

struct StatsView: View {
    @ObservedObject private var store = RollHistoryStore.shared
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            NeonGrid()

            VStack(spacing: 0) {
                // header
                HStack {
                    BackButton()
                    Spacer()
                    Text("STATS")
                        .font(.custom("SpaceGrotesk-Bold", size: 14))
                        .tracking(2)
                        .foregroundStyle(.white.opacity(0.6))
                    Spacer()
                    BackButton().opacity(0)
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 12)

                if store.totalRolls == 0 {
                    Spacer()
                    VStack(spacing: 16) {
                        Image(systemName: "chart.bar.xaxis")
                            .font(.system(size: 56, weight: .thin))
                            .foregroundStyle(.white.opacity(0.15))
                        Text("No stats yet")
                            .font(.custom("SpaceGrotesk-Medium", size: 16))
                            .foregroundStyle(.white.opacity(0.3))
                        Text("roll some dice first!")
                            .font(.custom("SpaceGrotesk-Medium", size: 13))
                            .foregroundStyle(.white.opacity(0.15))
                            .tracking(1)
                    }
                    Spacer()
                } else {
                    ScrollView {
                        VStack(spacing: 16) {

                            // MARK: top 4 stat cards
                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                                StatCard(
                                    icon: "dice.fill",
                                    title: "TOTAL ROLLS",
                                    value: "\(store.totalRolls)",
                                    color: Color.neons[0]
                                )
                                StatCard(
                                    icon: "star.fill",
                                    title: "LUCKY NUMBER",
                                    value: store.luckyNumber.map { "\($0)" } ?? "-",
                                    color: Color.neons[1]
                                )
                                StatCard(
                                    icon: "arrow.up.circle.fill",
                                    title: "HIGHEST TOTAL",
                                    value: store.highestTotal.map { "\($0)" } ?? "-",
                                    color: Color.neons[2]
                                )
                                StatCard(
                                    icon: "flame.fill",
                                    title: "BEST STREAK",
                                    value: store.bestStreak > 0 ? "\(store.bestStreak)" : "-",
                                    color: Color.neons[3]
                                )
                            }

                            // MARK: all sixes card
                            if store.allSixesCount > 0 {
                                HStack(spacing: 14) {
                                    Text("🎲")
                                        .font(.system(size: 32))
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("ALL SIXES")
                                            .font(.custom("SpaceGrotesk-Bold", size: 11))
                                            .tracking(2)
                                            .foregroundStyle(.yellow.opacity(0.6))
                                        Text("rolled \(store.allSixesCount) time\(store.allSixesCount == 1 ? "" : "s")")
                                            .font(.custom("Orbitron-Bold", size: 20))
                                            .foregroundStyle(.yellow)
                                    }
                                    Spacer()
                                }
                                .padding(.horizontal, 20)
                                .padding(.vertical, 16)
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(.white.opacity(0.04))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 16)
                                                .strokeBorder(.yellow.opacity(0.4), lineWidth: 1)
                                        )
                                )
                            }

                            // MARK: frequency bar chart
                            VStack(alignment: .leading, spacing: 12) {
                                Text("NUMBER FREQUENCY")
                                    .font(.custom("SpaceGrotesk-Bold", size: 11))
                                    .tracking(2)
                                    .foregroundStyle(.white.opacity(0.3))

                                let freq = store.numberFrequency
                                let maxCount = freq.values.max() ?? 1

                                VStack(spacing: 8) {
                                    ForEach(1...6, id: \.self) { n in
                                        let count = freq[n] ?? 0
                                        let pct = CGFloat(count) / CGFloat(maxCount)
                                        let color = Color.neons[(n - 1) % Color.neons.count]

                                        HStack(spacing: 10) {
                                            // die icon
                                            Image(systemName: "die.face.\(n)")
                                                .font(.system(size: 18, weight: .thin))
                                                .foregroundStyle(color)
                                                .frame(width: 24)

                                            // bar
                                            GeometryReader { geo in
                                                ZStack(alignment: .leading) {
                                                    RoundedRectangle(cornerRadius: 4)
                                                        .fill(.white.opacity(0.06))
                                                        .frame(maxWidth: .infinity)

                                                    RoundedRectangle(cornerRadius: 4)
                                                        .fill(color.opacity(0.8))
                                                        .frame(width: max(4, geo.size.width * pct))
                                                        .shadow(color: color.opacity(0.5), radius: 4)
                                                }
                                            }
                                            .frame(height: 20)

                                            // count
                                            Text("\(count)")
                                                .font(.custom("Orbitron-Bold", size: 12))
                                                .foregroundStyle(count > 0 ? color : .white.opacity(0.2))
                                                .frame(width: 28, alignment: .trailing)
                                        }
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                            .padding(.vertical, 16)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(.white.opacity(0.04))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 16)
                                            .strokeBorder(.white.opacity(0.08), lineWidth: 1)
                                    )
                            )
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 40)
                    }
                }
            }
        }
        .navigationBarBackButtonHidden()
        .toolbar(.hidden, for: .navigationBar)
        .gesture(
            DragGesture()
                .onEnded { v in
                    if v.translation.width > 80 { dismiss() }
                }
        )
    }
}

// MARK: - Stat Card
private struct StatCard: View {
    let icon: String
    let title: String
    let value: String
    let color: Color

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundStyle(color)
                .shadow(color: color.opacity(0.6), radius: 6)

            Text(title)
                .font(.custom("SpaceGrotesk-Bold", size: 10))
                .tracking(1.5)
                .foregroundStyle(.white.opacity(0.3))

            Text(value)
                .font(.custom("Orbitron-Bold", size: 28))
                .foregroundStyle(color)
                .minimumScaleFactor(0.6)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.white.opacity(0.04))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(color.opacity(0.2), lineWidth: 1)
                )
        )
    }
}

#Preview {
    NavigationStack { StatsView() }
}
