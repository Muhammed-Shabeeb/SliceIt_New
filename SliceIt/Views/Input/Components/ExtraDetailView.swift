//
//  ExtraDetailView.swift
//  SliceIt
//
//  Created by Macbook Pro on 09/12/26.
//
import SwiftUI

struct ExtraDetailView: View {
    
    @Binding var addExtraSlice: Bool
    var body: some View {
        
        HStack{
            Text("Extra Details")
                .font(AppTheme.Typography.screenTitle)
            Spacer()
        }
        Toggle("🎁 Add Extra Slice ?", isOn: $addExtraSlice)
            .tint(.orange)
        
    }
}
