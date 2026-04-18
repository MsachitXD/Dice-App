//
//  VerticalColumn.swift
//  Dice App
//
//  Created by Sachit Mittal on 18/04/26.
//

import SwiftUI

struct VerticalColumn: View {
    var body: some View {
        GeometryReader { geo in
            let height = max(geo.size.height, 1)
            
            TimelineView(.animation) { timeline in
                let time = timeline.date.timeIntervalSinceReferenceDate
                let speed: CGFloat = 40
                
                let offset = (CGFloat(time) * speed)
                    .truncatingRemainder(dividingBy: height)
                
                VStack(spacing: 12) {
                    content
                    content
                }
                .offset(y: offset - height) // 👈 move DOWN
            }
        }
        .frame(width: 40)
    }
    
    var content: some View {
        VStack(spacing: -35) {
            ForEach(0..<100, id: \.self) { _ in
                Image(systemName: "chevron.right")
                    .rotationEffect(.degrees(90)) // 👉 point DOWN
                    .font(.system(size: 90))
                    .foregroundColor(.black)
            }
        }
    }
}

#Preview {
    VerticalColumn()
}
