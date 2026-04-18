//
//  HorizontalRow.swift
//  Dice App
//
//  Created by Sachit Mittal on 18/04/26.
//

import SwiftUI

struct HorizontalRow: View {
    @State private var offset: CGFloat = 0
    
    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width
            
            HStack(spacing: 12) {
                content
                content
            }
            .offset(x: offset)
            .onAppear {
                offset = -width
                withAnimation(.linear(duration: 4).repeatForever(autoreverses: false)) {
                    offset = 0
                }
            }
        }
        .frame(height: 40)
    }
    
    var content: some View {
        HStack(spacing: -20) {
            ForEach(0..<200, id: \.self) { _ in
                Image(systemName: "chevron.right")
                    .font(.system(size: 80))
                    .foregroundColor(.black)
            }
        }
    }
}

#Preview {
    HorizontalRow()
}
