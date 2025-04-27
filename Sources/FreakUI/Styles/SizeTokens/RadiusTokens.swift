//
//  RadiusTokens.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 27.04.2025.
//

import SwiftUI

public extension CGFloat {
    /// Solid: 0, Smooth: 0
    static var radiusNone:        Self {
        switch ThemeManager.shared.style {
        case .solid, .smooth:
            return 0
        }
    }
    
    /// Solid: 1, Smooth: 1
    static var radiusFixed1:      Self {
        switch ThemeManager.shared.style {
        case .solid, .smooth:
            return 1
        }
    }
    
    /// Solid: 8, Smooth: 16
    static var radiusStandard:    Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 8
        case .smooth:
            return 16
        }
    }
    
    /// Solid: 2, Smooth: 4
    static var radius4XS:         Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 2
        case .smooth:
            return 4
        }
    }
    
    /// Solid: 4, Smooth: 6
    static var radius3XS:         Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 4
        case .smooth:
            return 6
        }
    }
    
    /// Solid: 6, Smooth: 8
    static var radius2XS:         Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 6
        case .smooth:
            return 8
        }
    }
    
    /// Solid: 8, Smooth: 10
    static var radiusXS:          Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 8
        case .smooth:
            return 10
        }
    }
    
    /// Solid: 10, Smooth: 12
    static var radiusS:           Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 8
        case .smooth:
            return 10
        }
    }
    
    /// Solid: 12, Smooth: 14
    static var radiusM:           Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 12
        case .smooth:
            return 14
        }
    }
    
    /// Solid: 14, Smooth: 16
    static var radiusL:           Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 14
        case .smooth:
            return 16
        }
    }
    
    /// Solid: 16, Smooth: 18
    static var radiusXL:          Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 16
        case .smooth:
            return 18
        }
    }
    
    /// Solid: 32, Smooth: 32
    static var radiusFixed32:     Self {
        switch ThemeManager.shared.style {
        case .solid, .smooth:
            return 32
        }
    }
    
    /// Solid: 48, Smooth: 48
    static var radiusFixed48:     Self {
        switch ThemeManager.shared.style {
        case .solid, .smooth:
            return 48
        }
    }
}
