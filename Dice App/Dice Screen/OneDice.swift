//
//  OneDice.swift
//  Dice App
//
//  Created by Sachit Mittal on 17/04/26.
//

import SwiftUI

struct OneDice: View {
    @State private var trigger = 0

    var body: some View {
        GeometryReader { geo in
            AutoColor(trigger: trigger)
                .frame(width: geo.size.width, height: geo.size.height)
        }
        .ignoresSafeArea()
        .onTapGesture { trigger += 1 }
    }
}

#Preview {
    OneDice()
}
