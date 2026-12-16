//
//  AppetiteSegmentedView.swift
//  SliceIt
//
//  Created by Macbook Pro on 09/12/26.
//

import SwiftUI

struct AppetiteSegmentedView: View {
    @Binding var appetiteLevel: AppetiteLevel
    
    var body: some View {
        VStack{
            HStack{
                Text("Appetite Level")
                    .font(AppTheme.Typography.screenTitle)
                Spacer()
            }
            
            Picker("Appetite", selection: $appetiteLevel) {
                ForEach (AppetiteLevel.allCases){ item in
                    Text(item.rawValue).tag(item)
                }
            }.pickerStyle(.segmented)
        }
    }
}
#Preview {
    AppetiteSegmentedView(appetiteLevel:.constant(.average))
}
