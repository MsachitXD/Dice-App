//
//  NeonGrid.swift
//  Dice App
//
//  Created by Sachit Mittal on 07/12/26.
//

import SwiftUI

// MARK: - Decorative neon grid background
struct NeonGrid: View {
    var body: some View {
        GeometryReader { geo in
            let cols = Int(geo.size.width / 60) + 1
            let rows = Int(geo.size.height / 60) + 1

            Path { path in
                for c in 0...cols {
                    let x = CGFloat(c) * 60
                    path.move(to: CGPoint(x: x, y: 0))
                    path.addLine(to: CGPoint(x: x, y: geo.size.height))
                }
                for r in 0...rows {
                    let y = CGFloat(r) * 60
                    path.move(to: CGPoint(x: 0, y: y))
                    path.addLine(to: CGPoint(x: geo.size.width, y: y))
                }
            }
            .stroke(Color.neons[0], lineWidth: 0.5)
        }
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        NeonGrid().opacity(0.1).ignoresSafeArea()
    }
}
