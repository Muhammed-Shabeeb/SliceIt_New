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
    @State var isPresented: Bool = false
    
    var body: some View {
        NavigationStack {
            VStack{
                HeaderView(title: "Pizza Party Planner") {
                    //Back Button Action goes here
                }
                
                VStack(spacing: 28){
                    //stepper view
                    VStack{
                        //Who's coming
                        HStack{
                            Text("Who's Coming?")
                                .font(AppTheme.Typography.screenTitle)
                            Spacer()
                        }
                        
                        GuestCountRow(guestImage: "🙍", guestType: "Adults", count: count)
                        Divider()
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
                
                //See My Pizza Plan
                Button {
                    isPresented = true
                } label: {
                    Text("See My Pizza Plan")
                }.padding()
                    .buttonStyle(PrimaryGradientButtonStyle())
                
                
            }
            .padding()
            .background(AppTheme.Gradients.screenBackground)
            
            .navigationDestination(isPresented: $isPresented) {
                PlanResultView()
            }
        }
    }
}

#Preview {
    PartyInputView(count: 1, appetiteLevel: AppetiteLevel.average)
}
