//
//  DiceView.swift
//  Dice App
//
//  Created by Sachit Mittal on 17/04/26.
//

import SwiftUI

struct DiceView: View {
    let number: Int

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let dotSize = min(w, h) * 0.13

            ZStack {
                dot(x: 0.5, y: 0.5, size: dotSize, show: [1,3,5].contains(number), w: w, h: h)
                dot(x: 0.72, y: 0.28, size: dotSize, show: number >= 2, w: w, h: h)
                dot(x: 0.28, y: 0.72, size: dotSize, show: number >= 2, w: w, h: h)
                dot(x: 0.28, y: 0.28, size: dotSize, show: number >= 4, w: w, h: h)
                dot(x: 0.72, y: 0.72, size: dotSize, show: number >= 4, w: w, h: h)
                dot(x: 0.28, y: 0.5, size: dotSize, show: number == 6, w: w, h: h)
                dot(x: 0.72, y: 0.5, size: dotSize, show: number == 6, w: w, h: h)
            }
        }
    }

    func dot(x: CGFloat, y: CGFloat, size: CGFloat, show: Bool, w: CGFloat, h: CGFloat) -> some View {
        Circle()
            .fill(Color.white)
            .frame(width: size, height: size)
            .shadow(color: .black.opacity(0.2), radius: 3)
            .opacity(show ? 1 : 0)
            .position(x: w * x, y: h * y)
    }
}


#Preview {
    DiceView(number: 6)
        .frame(width: 350, height: 350)
        .background(Color.red)
}
