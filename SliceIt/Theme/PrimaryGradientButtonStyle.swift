//
//  PrimaryGradientButtonStyle.swift
//  SliceIt
//
//  Created by Abhishek J  on 07/12/26.
//

import SwiftUI

struct PrimaryGradientButtonStyle: ButtonStyle{
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(maxWidth: .infinity)
            .font(AppTheme.Typography.button)
            .foregroundStyle(AppTheme.Colors.textOnGradient)
            .padding(.vertical, AppTheme.Spacing.md)
            .background(
                Capsule()
                    .fill(AppTheme.Gradients.primaryButton)
                
                    .strokeBorder(AppTheme.Colors.cardBorder)
            )
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
            .brightness(configuration.isPressed ? -0.04 : 0.0)
            .animation(
                .spring(response: 0.22, dampingFraction: 0.65, blendDuration: 0.05),
                value: configuration.isPressed
            )
    }
}


extension ButtonStyle where Self == PrimaryGradientButtonStyle{
    static var primaryButtonStyle: PrimaryGradientButtonStyle{
        PrimaryGradientButtonStyle()
    }
}
