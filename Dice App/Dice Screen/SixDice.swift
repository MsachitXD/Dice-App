//
//  SixDice.swift
//  Dice App
//
//  Created by Sachit Mittal on 17/04/26.
//

import SwiftUI

struct SixDice: View {
    @State private var trigger = 0

    var body: some View {
        GeometryReader { geo in
            let cellW = geo.size.width / 2
            let cellH = geo.size.height / 3

            VStack(spacing: 0) {
                HStack(spacing: 0) {
                    AutoColor(trigger: trigger).frame(width: cellW, height: cellH)
                    AutoColor(trigger: trigger).frame(width: cellW, height: cellH)
                }
                HStack(spacing: 0) {
                    AutoColor(trigger: trigger).frame(width: cellW, height: cellH)
                    AutoColor(trigger: trigger).frame(width: cellW, height: cellH)
                }
                HStack(spacing: 0) {
                    AutoColor(trigger: trigger).frame(width: cellW, height: cellH)
                    AutoColor(trigger: trigger).frame(width: cellW, height: cellH)
                }
            }
        }
        .ignoresSafeArea()
        .onTapGesture { trigger += 1 }
    }
}

#Preview {
    SixDice()
}
