//
//  Home.swift
//  Dice App
//
//  Created by Sachit Mittal on 18/04/26.
//

import SwiftUI

struct Home: View {
    @State private var selectedDice = "Choose Dice"
    var body: some View {
        NavigationStack{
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
                        Text("ROLL")
                            .font(.system(size: 100))
                            .fontWeight(.thin)
                        
                        Text("XD")
                            .font(.system(size: 110))
                            .bold()
                    }
                    Spacer()
                    
                    Menu {
                        ForEach(1...6, id: \.self) { i in
                            Button("\(i) Dice") {
                                selectedDice = "\(i) Dice"
                            }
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
                    // ENTER Navigation
                    NavigationLink(value: selectedDice) {
                        Text("ENTER")
                            .font(.title)
                            .bold()
                            .frame(width: 300, height: 50)
                            .background(Color.black)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .disabled(selectedDice == "Choose Dice")
                }
            }
            // 🔁 Navigation Logic
            .navigationDestination(for: String.self) { value in
                switch value {
                case "1 Dice":
                    OneDice()
                case "2 Dice":
                    TwoDice()
                case "3 Dice":
                    ThreeDice()
                case "4 Dice":
                    FourDice()
                case "5 Dice":
                    FiveDice()
                case "6 Dice":
                    SixDice()
                default:
                    Text("Coming Soon")
                }
            }
        }
    }
}

#Preview {
    Home()
}
