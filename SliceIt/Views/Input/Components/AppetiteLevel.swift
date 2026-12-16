//
//  AppetiteLevel.swift
//  SliceIt
//
//  Created by Macbook Pro on 09/12/26.
//

import SwiftUI

enum AppetiteLevel: String, CaseIterable, Identifiable{
    var id: UUID{
        UUID()
    }
    
    case light = "Light"
    case average = "Average"
    case hungry = "Hungry"
    
    
    var adultSlice: Int{
        switch self{
        case .light:
            return 4
        case .average:
            return 6
        case .hungry:
            return 8
        }
    }
    
    var kidSlice: Int{
        switch self{
        case .light:
            return 2
        case .average:
            return 4
        case .hungry:
            return 6
        }
    }
}
