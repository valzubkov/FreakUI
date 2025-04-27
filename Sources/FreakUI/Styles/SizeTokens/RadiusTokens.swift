//
//  RadiusTokens.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 27.04.2025.
//

import SwiftUI

public extension CGFloat {
    /// Small: 0, Medium: 0, Large: 0
    static var radiusNone:        Self {
        switch ThemeManager.shared.radiusScale {
        case .small, .medium, .large:
            return 0
        }
    }
    
    /// Small: 1, Medium: 1, Large: 1
    static var radiusFixed1:      Self {
        switch ThemeManager.shared.radiusScale {
        case .small, .medium, .large:
            return 1
        }
    }
    
    /// Small: 8, Medium: 16, Large: 24
    static var radiusStandard:    Self {
        switch ThemeManager.shared.radiusScale {
        case .small:
            return 8
        case .medium:
            return 16
        case .large:
            return 24
        }
    }
    
    /// Small: 2, Medium: 4, Large: 6
    static var radius4XS:         Self {
        switch ThemeManager.shared.radiusScale {
        case .small:
            return 2
        case .medium:
            return 4
        case .large:
            return 6
        }
    }
    
    /// Small: 4, Medium: 6, Large: 8
    static var radius3XS:         Self {
        switch ThemeManager.shared.radiusScale {
        case .small:
            return 4
        case .medium:
            return 6
        case .large:
            return 8
        }
    }
    
    /// Small: 6, Medium: 8, Large: 10
    static var radius2XS:         Self {
        switch ThemeManager.shared.radiusScale {
        case .small:
            return 6
        case .medium:
            return 8
        case .large:
            return 10
        }
    }
    
    /// Small: 8, Medium: 10, Large: 12
    static var radiusXS:          Self {
        switch ThemeManager.shared.radiusScale {
        case .small:
            return 8
        case .medium:
            return 10
        case .large:
            return 12
        }
    }
    
    /// Small: 10, Medium: 12, Large: 14
    static var radiusS:           Self {
        switch ThemeManager.shared.radiusScale {
        case .small:
            return 10
        case .medium:
            return 12
        case .large:
            return 14
        }
    }
    
    /// Small: 12, Medium: 14, Large: 16
    static var radiusM:           Self {
        switch ThemeManager.shared.radiusScale {
        case .small:
            return 12
        case .medium:
            return 14
        case .large:
            return 16
        }
    }
    
    /// Small: 14, Medium: 16, Large: 18
    static var radiusL:           Self {
        switch ThemeManager.shared.radiusScale {
        case .small:
            return 14
        case .medium:
            return 16
        case .large:
            return 18
        }
    }
    
    /// Small: 16, Medium: 18, Large: 20
    static var radiusXL:          Self {
        switch ThemeManager.shared.radiusScale {
        case .small:
            return 16
        case .medium:
            return 18
        case .large:
            return 20
        }
    }
    
    /// Small: 32, Medium: 32, Large: 32
    static var radiusFixed32:     Self {
        switch ThemeManager.shared.radiusScale {
        case .small, .medium, .large:
            return 32
        }
    }
    
    /// Small: 48, Medium: 48, Large: 48
    static var radiusFixed48:     Self {
        switch ThemeManager.shared.radiusScale {
        case .small, .medium, .large:
            return 48
        }
    }
}
