//
//  Home.swift
//  Dice App
//
//  Created by Sachit Mittal on 18/04/26.
//

import SwiftUI

struct Home: View {
    @State private var selectedDice = "Select Dice"
    var body: some View {
        ZStack{
            
            ZStack {
                Color.white
                    .ignoresSafeArea()
                
                // TOP + BOTTOM
                VStack {
                    HorizontalRow()
                        .rotationEffect(.degrees(10)) // make it vertical
                    Spacer()
                    HorizontalRow()
                        .rotationEffect(.degrees(-55)) // make it vertical
                }
                
                // LEFT + RIGHT
                HStack {
                    VerticalColumn()
                        .rotationEffect(.degrees(-30)) // make it vertical
                    Spacer()
                    VerticalColumn()
                        .rotationEffect(.degrees(-200)) // make it vertical
                }
            }
            
            .blur(radius: 8.5)
            
            VStack(spacing: 50) {
                
                Spacer()
                
                // 🔝 Title
                HStack {
                    Text("Dice")
                        .font(.system(size: 100))
                        .fontWeight(.thin)
                    
                    Text("X")
                        .font(.system(size: 110))
                        .bold()
                }
                
                Spacer()
                
                // 📋 Dropdown Menu
                Menu {
                    Button("1 Dice") {
                        selectedDice = "1 Dice"
                    }
                    Button("2 Dice") {
                        selectedDice = "2 Dice"
                    }
                    Button("3 Dice") {
                        selectedDice = "3 Dice"
                    }
                    Button("4 Dice") {
                        selectedDice = "4 Dice"
                    }
                    Button("5 Dice") {
                        selectedDice = "5 Dice"
                    }
                    Button("6 Dice") {
                        selectedDice = "6 Dice"
                    }
                } label: {
                    HStack {
                        Text(selectedDice)
                        Image(systemName: "chevron.down")
                    }
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.black)
                    .padding()
                    .frame(width: 300)
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(10)
                }
                
                // 🔘 Enter Button
                Button(action: {
                    print("Selected: \(selectedDice)")
                }) {
                    Text("ENTER")
                        .font(.title)
                        .bold()
                        .frame(width: 300, height: 50)
                        .background(Color.black)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }

        }
    }
}

#Preview {
    Home()
}
