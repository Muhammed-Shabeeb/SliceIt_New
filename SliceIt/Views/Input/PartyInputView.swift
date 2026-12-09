//
//  PartyInputView.swift
//  SliceIt
//
//  Created by Abhishek J  on 08/12/26.
//

import SwiftUI

struct PartyInputView: View {
    var count: Int = 1
    @State var appetiteLevel: AppetiteLevel = .average
    @State var addExtraSlice: Bool = false
    
    var body: some View {
        VStack{
            HeaderView(title: "Pizza Party Planner") {
                //Back Button Action goes here
            }
            
            VStack{
                //stepper view
                VStack{
                    //Who's coming
                    HStack{
                        Text("Who's Coming?")
                            .font(AppTheme.Typography.screenTitle)
                        Spacer()
                    }
                    
                    GuestCountRow(guestImage: "🙍", guestType: "Adults", count: count)
                    GuestCountRow(guestImage: "🎈", guestType: "Kids", count: count)
                }
                Divider()
                
                //Appetite Level
                AppetiteSegmentedView(appetiteLevel: $appetiteLevel)
                Divider()
            
                //Extra Details
                ExtraDetailView(addExtraSlice: $addExtraSlice)
                
                Spacer()
                
            }
            .cardStyle()
        }
        .padding(.horizontal)
        .background(AppTheme.Gradients.screenBackground)
    }
}

#Preview {
    PartyInputView(count: 1, appetiteLevel: AppetiteLevel.average)
}
