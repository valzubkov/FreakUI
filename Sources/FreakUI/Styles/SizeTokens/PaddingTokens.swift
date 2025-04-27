//
//  PaddingTokens.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 27.04.2025.
//

import SwiftUI

public extension CGFloat {
    /// Small: 0, Medium: 0, Large: 0
    static var paddingNone:        Self {
        switch ThemeManager.shared.spacingScale {
        case .small, .medium, .large:
            return 0
        }
    }
    
    /// Small: 1, Medium: 1, Large: 1
    static var paddingFixed1:      Self {
        switch ThemeManager.shared.spacingScale {
        case .small, .medium, .large:
            return 1
        }
    }
    
    /// Small: 16, Medium: 16, Large: 16
    static var paddingStandard:    Self {
        switch ThemeManager.shared.spacingScale {
        case .small, .medium, .large:
            return 16
        }
    }
    
    /// Small: 2, Medium: 4, Large: 6
    static var padding4XS:         Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 2
        case .medium:
            return 4
        case .large:
            return 6
        }
    }
    
    /// Small: 4, Medium: 6, Large: 8
    static var padding3XS:         Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 4
        case .medium:
            return 6
        case .large:
            return 8
        }
    }
    
    /// Small: 6, Medium: 8, Large: 10
    static var padding2XS:         Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 6
        case .medium:
            return 8
        case .large:
            return 10
        }
    }
    
    /// Small: 8, Medium: 10, Large: 12
    static var paddingXS:          Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 8
        case .medium:
            return 10
        case .large:
            return 12
        }
    }
    
    /// Small: 10, Medium: 12, Large: 14
    static var paddingS:           Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 10
        case .medium:
            return 12
        case .large:
            return 14
        }
    }
    
    /// Small: 12, Medium: 14, Large: 16
    static var paddingM:           Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 12
        case .medium:
            return 14
        case .large:
            return 16
        }
    }
    
    /// Small: 14, Medium: 16, Large: 18
    static var paddingL:           Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 14
        case .medium:
            return 16
        case .large:
            return 18
        }
    }
    
    /// Small: 16, Medium: 18, Large: 20
    static var paddingXL:          Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 16
        case .medium:
            return 18
        case .large:
            return 20
        }
    }
    
    /// Small: 18, Medium: 20, Large: 22
    static var padding2XL:         Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 18
        case .medium:
            return 20
        case .large:
            return 22
        }
    }
    
    /// Small: 20, Medium: 22, Large: 24
    static var padding3XL:         Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 20
        case .medium:
            return 22
        case .large:
            return 24
        }
    }
    
    /// Small: 22, Medium: 24, Large: 26
    static var padding4XL:         Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 22
        case .medium:
            return 24
        case .large:
            return 26
        }
    }
    
    /// Small: 24, Medium: 26, Large: 28
    static var padding5XL:         Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 24
        case .medium:
            return 26
        case .large:
            return 28
        }
    }
    
    /// Small: 32, Medium: 32, Large: 32
    static var paddingFixed32:     Self {
        switch ThemeManager.shared.spacingScale {
        case .small, .medium, .large:
            return 32
        }
    }
    
    /// Small: 48, Medium: 48, Large: 48
    static var paddingFixed48:     Self {
        switch ThemeManager.shared.spacingScale {
        case .small, .medium, .large:
            return 48
        }
    }
    
    /// Small: 56, Medium: 56, Large: 56
    static var paddingFixed56:     Self {
        switch ThemeManager.shared.spacingScale {
        case .small, .medium, .large:
            return 56
        }
    }
    
    /// Small: 72, Medium: 72, Large: 72
    static var paddingFixed72:     Self {
        switch ThemeManager.shared.spacingScale {
        case .small, .medium, .large:
            return 72
        }
    }
}
