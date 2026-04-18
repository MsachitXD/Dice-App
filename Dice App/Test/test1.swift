////
////  test1.swift
////  Dice App
////
////  Created by Sachit Mittal on 18/04/26.
////
//
//import SwiftUI
//
//struct test1: View {
//    
//    @State private var offset: CGFloat = 0
//    
//    var body: some View {
//        ZStack {
//            Color.white
//                .ignoresSafeArea()
//            
//            GeometryReader { geo in
//                let width = geo.size.width
//                
//                HStack(spacing: 12) {
//                    // Repeat twice for seamless loop
//                    row
//                    row
//                }
//                .offset(x: offset)
//                .onAppear {
//                    offset = -width
//                    withAnimation(.linear(duration: 4).repeatForever(autoreverses: false)) {
//                        offset = 0
//                    }
//                }
//            }
//        }
//    }
//    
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
//    test1()
//}
