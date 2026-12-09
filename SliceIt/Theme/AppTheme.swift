//
//  AppTheme.swift
//  SliceIt
//
//  Created by Abhishek J  on 07/12/26.
//

import SwiftUI

enum AppTheme{
    
    
    // MARK: - Spacing/Padding
    enum Spacing{
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
    }
    
    // MARK: - Corner Radii
    enum Radius{
        static let sm: CGFloat = 12
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
    }
    
    // MARK: - Fonts
    
    enum Typography{
        
        static let headerTitle = Font.system(size: 35, weight: .heavy, design: .rounded)
        static let screenTitle = Font.system(size: 28, weight: .bold, design: .rounded)
        static let sectionTitle = Font.system(size: 18, weight: .semibold, design: .rounded)
        static let body = Font.system(size: 16, weight: .regular, design: .default)
        static let caption = Font.system(size: 13, weight: .medium, design: .default)
        static let button = Font.system(size: 20, weight: .semibold, design: .rounded)
    }
    
    // MARK: - Colors
    enum Colors {
        // Screen Background Stops
        static let bgTopLeading = Color(red: 0.99, green: 0.60, blue: 0.16)
        static let bgCenter = Color(red: 0.96, green: 0.34, blue: 0.25)
        static let bgBottomTrailing = Color(red: 0.85, green: 0.20, blue: 0.44)
        
        // Primary Button Stops (Golden Amber -> Tomato Red)
        static let buttonStart = Color(red: 0.99, green: 0.63, blue: 0.11)
        static let buttonEnd = Color(red: 0.95, green: 0.27, blue: 0.18)
        
        // Accent & Surfaces
        static let accentNumber = Color(red: 0.96, green: 0.31, blue: 0.14)
        static let cardSurface = Color(red: 0.97, green: 0.97, blue: 0.97)
        static let cardBorder = Color.white.opacity(0.6)
        static let textOnGradient = Color.white
        static let textPrimary = Color(red: 0.11, green: 0.11, blue: 0.12)
        static let textSecondary = Color(red: 0.25, green: 0.25, blue: 0.27)
    }
    
    // MARK: - Gradients
    enum Gradients {
        static let screenBackground = LinearGradient(
            colors: [
                Colors.bgTopLeading,
                Colors.bgCenter,
                Colors.bgBottomTrailing
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        
        static let primaryButton = LinearGradient(
            colors: [
                Colors.buttonStart,
                Colors.buttonEnd
            ],
            startPoint: .leading,
            endPoint: .trailing
        )
    }
}




