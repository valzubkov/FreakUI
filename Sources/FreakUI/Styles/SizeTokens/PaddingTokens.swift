//
//  PaddingTokens.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 27.04.2025.
//

import SwiftUI

public extension CGFloat {
    /// Solid: 0, Smooth: 0
    static var paddingNone:        Self {
        switch ThemeManager.shared.style {
        case .solid, .smooth:
            return 0
        }
    }
    
    /// Solid: 1, Smooth: 1
    static var paddingFixed1:      Self {
        switch ThemeManager.shared.style {
        case .solid, .smooth:
            return 1
        }
    }
    
    /// Solid: 16, Smooth: 16
    static var paddingStandard:    Self {
        switch ThemeManager.shared.style {
        case .solid, .smooth:
            return 16
        }
    }
    
    /// Solid: 2, Smooth: 4
    static var padding4XS:         Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 2
        case .smooth:
            return 4
        }
    }
    
    /// Solid: 4, Smooth: 6
    static var padding3XS:         Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 4
        case .smooth:
            return 6
        }
    }
    
    /// Solid: 6, Smooth: 8
    static var padding2XS:         Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 6
        case .smooth:
            return 8
        }
    }
    
    /// Solid: 8, Smooth: 10
    static var paddingXS:          Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 8
        case .smooth:
            return 10
        }
    }
    
    /// Solid: 10, Smooth: 12
    static var paddingS:           Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 10
        case .smooth:
            return 12
        }
    }
    
    /// Solid: 12, Smooth: 14
    static var paddingM:           Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 12
        case .smooth:
            return 14
        }
    }
    
    /// Solid: 14, Smooth: 16
    static var paddingL:           Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 14
        case .smooth:
            return 16
        }
    }
    
    /// Solid: 16, Smooth: 18
    static var paddingXL:          Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 16
        case .smooth:
            return 18
        }
    }
    
    /// Solid: 18, Smooth: 20
    static var padding2XL:         Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 18
        case .smooth:
            return 20
        }
    }
    
    /// Solid: 20, Smooth: 22
    static var padding3XL:         Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 20
        case .smooth:
            return 22
        }
    }
    
    /// Solid: 22, Smooth: 24
    static var padding4XL:         Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 22
        case .smooth:
            return 24
        }
    }
    
    /// Solid: 24, Smooth: 26
    static var padding5XL:         Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 24
        case .smooth:
            return 26
        }
    }
    
    /// Solid: 32, Smooth: 32
    static var paddingFixed32:     Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 32
        case .smooth:
            return 32
        }
    }
    
    /// Solid: 48, Smooth: 48
    static var paddingFixed48:     Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 48
        case .smooth:
            return 48
        }
    }
    
    /// Solid: 56, Smooth: 56
    static var paddingFixed56:     Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 56
        case .smooth:
            return 56
        }
    }
    
    /// Solid: 72, Smooth: 72
    static var paddingFixed72:     Self {
        switch ThemeManager.shared.style {
        case .solid:
            return 72
        case .smooth:
            return 72
        }
    }
}
