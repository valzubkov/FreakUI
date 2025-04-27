//
//  HeightTokens.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 27.04.2025.
//

import SwiftUI

public extension CGFloat {
    /// Solid: 18, Smooth: 20
    static var heightXS: Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 18
        case .smooth:
            return 20
        }
    }
    
    /// Solid: 26, Smooth: 28
    static var heightS: Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 26
        case .smooth:
            return 28
        }
    }
    
    /// Solid: 34, Smooth: 36
    static var heightM: Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 34
        case .smooth:
            return 36
        }
    }
    
    /// Solid: 48, Smooth: 50
    static var heightL: Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 48
        case .smooth:
            return 50
        }
    }
    
    /// Solid: 56, Smooth: 58
    static var heightXL: Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 56
        case .smooth:
            return 58
        }
    }
}
