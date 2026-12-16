//
//  GuestCountRow.swift
//  SliceIt
//
//  Created by Macbook Pro on 09/12/26.
//

import SwiftUI

struct GuestCountRow:View {
    var guestImage: String
    var guestType: String
    
    @State var count = 2
    
    var body: some View {
        HStack{
            Text(guestImage)
            Text(guestType)
                .bold()
            
            Spacer()
            
            Group{
                
                Button {
                    if(count >= 2){
                        count -= 1
                    }
                } label: {
                    Image(systemName: "minus")
                }.modifier(StepppertButtonModifier(buttonPosition: .left))
                
                Text("\(count)")
                    .padding(.horizontal,AppTheme.Spacing.sm)
                
                
                Button {
                    count += 1
                } label: {
                    Image(systemName: "plus")
                    
                }.modifier(StepppertButtonModifier(buttonPosition: .right))
                
            }
        }

    }
}

