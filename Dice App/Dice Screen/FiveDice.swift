//
//  FiveDice.swift
//  Dice App
//
//  Created by Sachit Mittal on 17/04/26.
//

import SwiftUI

struct FiveDice: View {
    @State private var trigger = 0

    var body: some View {
        VStack {
            HStack{
                AutoColor(trigger: trigger)
                Spacer()
                AutoColor(trigger: trigger)
            }
            HStack{
                AutoColor(trigger: trigger)
                Spacer()
                AutoColor(trigger: trigger)
            }
            
            AutoColor(trigger: trigger)
        }
        .onTapGesture {
            trigger += 1   // 👈 both will fire together
        }
    }
}


#Preview {
    FiveDice()
}
