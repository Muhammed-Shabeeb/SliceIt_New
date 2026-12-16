//
//  StepppertButtonModifier.swift
//  SliceIt
//
//  Created by Macbook Pro on 09/12/26.
//
import SwiftUI

enum ButtonPosition{
    case right
    case left
}



struct StepppertButtonModifier: ViewModifier{
    var buttonPosition: ButtonPosition
    
    func body(content: Content) -> some View {
        content
            .padding()
            .frame(width: 44,height: 44)
            .foregroundStyle(.white)
            .background(UnevenRoundedRectangle(
                topLeadingRadius: buttonPosition == .right ? 0 : 12,
                bottomLeadingRadius: buttonPosition == .right ? 0 :12,
                bottomTrailingRadius:  buttonPosition == .right ? 12 : 0,
                topTrailingRadius: buttonPosition == .right ? 12 : 0
            )
                .fill(.red)
            )
                    
    }
    
}
