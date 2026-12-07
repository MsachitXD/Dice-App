//
//  DiceView.swift
//  Dice App
//
//  Created by Sachit Mittal on 07/12/26.
//

import SwiftUI
import Combine

struct DiceView: View {
    let number: Int
    let color: Color
    var isLocked: Bool = false          // 🔒 NEW

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let pipSize = min(w, h) * 0.16
            let pips = pipLayouts[number] ?? []

            ZStack {
                RoundedRectangle(cornerRadius: min(w, h) * 0.18)
                    .fill(Color.black)
                    .overlay(
                        RoundedRectangle(cornerRadius: min(w, h) * 0.18)
                            .strokeBorder(color, lineWidth: isLocked ? 3.5 : 2.5)
                    )
                    .shadow(color: color.opacity(isLocked ? 0.9 : 0.5),
                            radius: isLocked ? 22 : 14, x: 0, y: 0)

                ForEach(pips.indices, id: \.self) { i in
                    Circle().fill(color)
                        .frame(width: pipSize, height: pipSize)
                        .shadow(color: color, radius: 5, x: 0, y: 0)
                        .position(x: w * pips[i].0, y: h * pips[i].1)
                }

                // number label
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Text("\(number)")
                            .font(.system(size: min(w, h) * 0.18,
                                         weight: .bold, design: .rounded))
                            .foregroundStyle(color.opacity(0.45))
                            .padding(10)
                    }
                }

                // 🔒 Lock overlay
                if isLocked {
                    RoundedRectangle(cornerRadius: min(w, h) * 0.18)
                        .fill(color.opacity(0.12))

                    Image(systemName: "lock.fill")
                        .font(.system(size: min(w, h) * 0.22, weight: .bold))
                        .foregroundStyle(color)
                        .shadow(color: color, radius: 8)
                }
            }
        }
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        DiceView(number: 5, color: .neons[0])
            .frame(width: 160, height: 160)
    }
}
