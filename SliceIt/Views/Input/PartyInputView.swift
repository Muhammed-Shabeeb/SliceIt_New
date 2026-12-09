//
//  PartyInputView.swift
//  SliceIt
//
//  Created by Abhishek J  on 08/12/26.
//

import SwiftUI

struct PartyInputView: View {
    var body: some View {
        VStack{
            HeaderView(title: "Pizza Party Planner") {
                //Back Button Action goes here
            }
           
            VStack{
                Spacer()
            }
            .cardStyle()
        }
        .padding(.horizontal)
        .background(AppTheme.Gradients.screenBackground)
    }
}

#Preview {
    PartyInputView()
}
