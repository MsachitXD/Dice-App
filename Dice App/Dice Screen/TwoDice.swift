//
//  TwoDice.swift
//  Dice App
//
//  Created by Sachit Mittal on 17/04/26.
//

import SwiftUI

struct TwoDice: View {
    @State private var trigger = 0

    var body: some View {
        GeometryReader { geo in
            let h = geo.size.height / 2
            let w = geo.size.width

            VStack(spacing: 0) {
                AutoColor(trigger: trigger).frame(width: w, height: h)
                AutoColor(trigger: trigger).frame(width: w, height: h)
            }
        }
        .ignoresSafeArea()
        .onTapGesture { trigger += 1 }
    }
}

#Preview {
    TwoDice()
}
