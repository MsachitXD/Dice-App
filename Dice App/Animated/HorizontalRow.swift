//
//  HorizontalRow.swift
//  Dice App
//
//  Created by Sachit Mittal on 18/04/26.
//

import SwiftUI

struct HorizontalRow: View {
    var body: some View {
        GeometryReader { geo in
            let width = max(geo.size.width, 1)
            
            TimelineView(.animation) { timeline in
                let time = timeline.date.timeIntervalSinceReferenceDate
                let speed: CGFloat = 40
                
                let offset = (CGFloat(time) * speed)
                    .truncatingRemainder(dividingBy: width)
                
                HStack(spacing: 12) {
                    content
                    content
                }
                .offset(x: offset - width) // 👈 key fix
            }
        }
        .frame(height: 40)
    }
    
    var content: some View {
        HStack(spacing: -25) {
            ForEach(0..<100, id: \.self) { _ in
                Image(systemName: "chevron.right")
                    .font(.system(size: 90))
                    .foregroundColor(.black)
            }
        }
    }
}

#Preview {
    HorizontalRow()
}
