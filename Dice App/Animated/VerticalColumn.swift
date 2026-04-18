//
//  VerticalColumn.swift
//  Dice App
//
//  Created by Sachit Mittal on 18/04/26.
//

import SwiftUI

struct VerticalColumn: View {
    @State private var offset: CGFloat = 0
    
    var body: some View {
        GeometryReader { geo in
            let height = geo.size.height
            
            VStack(spacing: 12) {
                content
                content
            }
            .offset(y: offset)
            .onAppear {
                offset = -height
                withAnimation(.linear(duration: 4).repeatForever(autoreverses: false)) {
                    offset = 0
                }
            }
        }
        .frame(width: 40)
    }
    
    var content: some View {
        VStack(spacing: -45) {
            ForEach(0..<200, id: \.self) { _ in
                Image(systemName: "chevron.right")
                    .rotationEffect(.degrees(90)) // make it vertical
                    .font(.system(size: 80))
                    .foregroundColor(.black)
            }
        }
    }
}

#Preview {
    VerticalColumn()
}
