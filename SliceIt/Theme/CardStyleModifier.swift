//
//  CardStyleModifier.swift
//  SliceIt
//
//  Created by Abhishek J  on 07/12/26.
//

import SwiftUI

struct CardStyleModifier: ViewModifier {
    var padding: CGFloat = AppTheme.Spacing.lg

    func body(content: Content) -> some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous)
                    .fill(AppTheme.Colors.cardSurface)
            )
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.Radius.lg, style: .continuous)
                    .stroke(AppTheme.Colors.cardBorder, lineWidth: 1)
            )
            .shadow(
                color: Color.black.opacity(0.14),
                radius: 16,
                x: 0,
                y: 8
            )

    }
}

extension View {
    func cardStyle(padding: CGFloat = AppTheme.Spacing.lg) -> some View {
        modifier(CardStyleModifier(padding: padding))
    }
}
