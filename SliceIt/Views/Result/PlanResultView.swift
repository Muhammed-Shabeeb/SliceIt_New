//
//  PlanResultView.swift
//  SliceIt
//
//  Created by Abhishek J  on 08/12/26.
//

import SwiftUI

struct PlanResultView: View {
    var body: some View {
        VStack{
            HeaderView(title: "The Math Is Done!") {
                //Back Button Action goes here
            }
           
            VStack{
                Spacer()
            }
            .cardStyle()
        }
        .padding(.horizontal)
        .background(AppTheme.Gradients.screenBackground)    }
}

#Preview {
    PlanResultView()
}
