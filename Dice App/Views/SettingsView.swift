//
//  SettingsView.swift
//  Dice App
//
//  Created by Sachit Mittal on 08/12/26.
//

import SwiftUI

struct SettingsView: View {
    @ObservedObject private var settings = SettingsStore.shared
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
                    Text("SETTINGS")
                        .font(.custom("SpaceGrotesk-Bold", size: 14))
                        .tracking(2)
                        .foregroundStyle(.white.opacity(0.6))
                    Spacer()
                    BackButton().opacity(0)
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 12)

                ScrollView {
                    VStack(spacing: 12) {

                        SettingsSection(title: "FEEDBACK") {
                            SettingsToggleRow(
                                icon: "speaker.wave.2.fill",
                                title: "Sound Effects",
                                subtitle: "Tick, roll and land sounds",
                                color: Color.neons[0],
                                isOn: $settings.soundEnabled
                            )
                            Divider().background(.white.opacity(0.08))
                            SettingsToggleRow(
                                icon: "iphone.radiowaves.left.and.right",
                                title: "Haptics",
                                subtitle: "Vibration feedback",
                                color: Color.neons[1],
                                isOn: $settings.hapticsEnabled
                            )
                            Divider().background(.white.opacity(0.08))
                            SettingsToggleRow(
                                icon: "sparkles",
                                title: "Confetti",
                                subtitle: "Celebrate all sixes",
                                color: Color.neons[2],
                                isOn: $settings.confettiEnabled
                            )
                        }

                        SettingsSection(title: "ABOUT") {
                            HStack {
                                Image(systemName: "dice.fill")
                                    .foregroundStyle(Color.neons[0])
                                    .frame(width: 28)
                                Text("Dicey")
                                    .font(.custom("SpaceGrotesk-Medium", size: 15))
                                    .foregroundStyle(.white)
                                Spacer()
                                Text("v1.0")
                                    .font(.custom("Orbitron-Bold", size: 13))
                                    .foregroundStyle(.white.opacity(0.3))
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 40)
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

// MARK: - Section
private struct SettingsSection<Content: View>: View {
    let title: String
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(title)
                .font(.custom("SpaceGrotesk-Bold", size: 11))
                .tracking(2)
                .foregroundStyle(.white.opacity(0.3))
                .padding(.horizontal, 16)
                .padding(.bottom, 8)

            VStack(spacing: 0) {
                content()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(.white.opacity(0.04))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .strokeBorder(.white.opacity(0.08), lineWidth: 1)
                    )
            )
        }
    }
}

// MARK: - Toggle Row
private struct SettingsToggleRow: View {
    let icon: String
    let title: String
    let subtitle: String
    let color: Color
    @Binding var isOn: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(color)
                .frame(width: 28)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.custom("SpaceGrotesk-Medium", size: 15))
                    .foregroundStyle(.white)
                Text(subtitle)
                    .font(.custom("SpaceGrotesk-Medium", size: 11))
                    .foregroundStyle(.white.opacity(0.3))
            }

            Spacer()

            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(color)
                .onChange(of: isOn) { HapticsManager.impact(.light) }
        }
        .padding(.vertical, 6)
    }
}

#Preview {
    NavigationStack { SettingsView() }
}
