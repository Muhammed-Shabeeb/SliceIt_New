//
//  SavedPlansView.swift
//  SliceIt
//
//  Created by Abhishek J  on 08/12/26.
//

import SwiftUI

struct SavedPlansView: View {
    var body: some View {
        VStack{
            HeaderView(title: "Pizza Party Planner")
           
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
    SavedPlansView()
}
