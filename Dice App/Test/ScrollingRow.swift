////
////  ScrollingRow.swift
////  Dice App
////
////  Created by Sachit Mittal on 18/04/26.
////
//
//import SwiftUI
//
//struct ScrollingRow: View {
//    @State private var offset: CGFloat = 0
//    var body: some View {
//        GeometryReader { geo in
//            let width = geo.size.width
//            HStack(spacing: 12) {
//                row
//                row
//            }
//            .offset(x: offset)
//            .onAppear {
//                offset = -width
//                withAnimation(.linear(duration: 4).repeatForever(autoreverses: false)) {
//                    offset = 0
//                }
//            }
//        }
//        .frame(height: 40)
//    }
//    var row: some View {
//        HStack(spacing: -35) {
//            ForEach(0..<50, id: \.self) { _ in
//                Image(systemName: "chevron.right")
//                    .font(.system(size: 90, weight: .bold))
//                    .foregroundColor(.black)
//            }
//        }
//    }
//}
//
//#Preview {
//    ScrollingRow()
//}
