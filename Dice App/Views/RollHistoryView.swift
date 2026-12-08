//
//  RollHistoryView.swift
//  Dice App
//
//  Created by Sachit Mittal on 08/12/26.
//

import SwiftUI

struct RollHistoryView: View {
    @ObservedObject private var store = RollHistoryStore.shared
    @Environment(\.dismiss) private var dismiss
    @State private var showClearConfirm = false

    private let timeFormatter: DateFormatter = {
        let f = DateFormatter()
        f.timeStyle = .short
        f.dateStyle = .short
        return f
    }()

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            NeonGrid()

            VStack(spacing: 0) {
                // header
                HStack {
                    BackButton()
                    Spacer()
                    Text("ROLL HISTORY")
                        .font(.custom("SpaceGrotesk-Bold", size: 14))
                        .tracking(2)
                        .foregroundStyle(.white.opacity(0.6))
                    Spacer()
                    BackButton().opacity(0)
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 12)

                if store.entries.isEmpty {
                    Spacer()
                    VStack(spacing: 16) {
                        Image(systemName: "die.face.1")
                            .font(.system(size: 56, weight: .thin))
                            .foregroundStyle(.white.opacity(0.15))
                        Text("No rolls yet")
                            .font(.custom("SpaceGrotesk-Medium", size: 16))
                            .foregroundStyle(.white.opacity(0.3))
                        Text("shake the phone to roll!")
                            .font(.custom("SpaceGrotesk-Medium", size: 13))
                            .foregroundStyle(.white.opacity(0.3))
                            .tracking(1)
                    }
                    Spacer()
                } else {
                    List {
                        ForEach(store.entries) { entry in
                            RollEntryRow(entry: entry, formatter: timeFormatter)
                                .listRowBackground(Color.clear)
                                .listRowSeparator(.hidden)
                                .listRowInsets(EdgeInsets(top: 5, leading: 20, bottom: 5, trailing: 20))
                                .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                    Button(role: .destructive) {
                                        withAnimation {
                                            store.remove(entry)
                                        }
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                        }
                    }
                    .listStyle(.plain)
                    .background(Color.clear)
                    .scrollContentBackground(.hidden)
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
        .confirmationDialog("Clear all history?", isPresented: $showClearConfirm, titleVisibility: .visible) {
            Button("Clear All", role: .destructive) {
                withAnimation { store.clear() }
            }
            Button("Cancel", role: .cancel) {}
        }
    }
}

// MARK: - Row
private struct RollEntryRow: View {
    let entry: RollEntry
    let formatter: DateFormatter

    var color: Color {
        entry.allSixes ? .yellow : Color.neons[entry.values.count % Color.neons.count]
    }

    var body: some View {
        HStack(spacing: 14) {
            // dice faces
            HStack(spacing: 6) {
                ForEach(entry.values.indices, id: \.self) { i in
                    Image(systemName: "die.face.\(entry.values[i])")
                        .font(.system(size: 22, weight: .thin))
                        .foregroundStyle(color)
                        .shadow(color: color.opacity(0.6), radius: 4)
                }
            }
            .frame(minWidth: 100, alignment: .leading)

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text("total \(entry.total)")
                    .font(.custom("Orbitron-Bold", size: 13))
                    .foregroundStyle(color)

                Text(formatter.string(from: entry.date))
                    .font(.custom("SpaceGrotesk-Medium", size: 11))
                    .foregroundStyle(.white.opacity(0.3))
            }

            if entry.allSixes {
                Text("🎲")
                    .font(.system(size: 18))
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(.white.opacity(0.04))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .strokeBorder(color.opacity(entry.allSixes ? 0.6 : 0.15), lineWidth: 1)
                )
        )
    }
}

#Preview {
    NavigationStack {
        RollHistoryView()
    }
}
