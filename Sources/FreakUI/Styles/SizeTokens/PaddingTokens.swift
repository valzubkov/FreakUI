//
//  PaddingTokens.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 27.04.2025.
//

import SwiftUI

public enum SpacingScale {
    case extraSmall
    case small
    case medium
    case large
    case extraLarge
}

public extension CGFloat {
    /// XS: 0, S: 0, M: 0, L: 0, XL: 0
    static var paddingNone:        Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall, .small, .medium, .large, .extraLarge:
            return 0
        }
    }
    
    /// XS: 1, S: 1, M: 1, L: 1, XL: 1
    static var paddingFixed1:      Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall, .small, .medium, .large, .extraLarge:
            return 1
        }
    }
    
    /// XS: 16, S: 16, M: 16, L: 16, XL: 16
    static var paddingStandard:    Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall, .small, .medium, .large, .extraLarge:
            return 16
        }
    }
    
    /// XS: 0, S: 2, M: 4, L: 6, XL: 8
    static var padding4XS:         Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall:
            return 0
        case .small:
            return 2
        case .medium:
            return 4
        case .large:
            return 6
        case .extraLarge:
            return 8
        }
    }
    
    /// XS: 2, S: 4, M: 6, L: 8, XL: 10
    static var padding3XS:         Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall:
            return 2
        case .small:
            return 4
        case .medium:
            return 6
        case .large:
            return 8
        case .extraLarge:
            return 10
        }
    }
    
    /// XS: 4, S: 6, M: 8, L: 10, XL: 12
    static var padding2XS:         Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall:
            return 4
        case .small:
            return 6
        case .medium:
            return 8
        case .large:
            return 10
        case .extraLarge:
            return 12
        }
    }
    
    /// XS: 6, S: 8, M: 10, L: 12, XL: 14
    static var paddingXS:          Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall:
            return 6
        case .small:
            return 8
        case .medium:
            return 10
        case .large:
            return 12
        case .extraLarge:
            return 14
        }
    }
    
    /// XS: 8, S: 10, M: 12, L: 14, XL: 16
    static var paddingS:           Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall:
            return 8
        case .small:
            return 10
        case .medium:
            return 12
        case .large:
            return 14
        case .extraLarge:
            return 16
        }
    }
    
    /// XS: 10, S: 12, M: 14, L: 16, XL: 18
    static var paddingM:           Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall:
            return 10
        case .small:
            return 12
        case .medium:
            return 14
        case .large:
            return 16
        case .extraLarge:
            return 18
        }
    }
    
    /// XS: 12, S: 14, M: 16, L: 18, XL: 20
    static var paddingL:           Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall:
            return 12
        case .small:
            return 14
        case .medium:
            return 16
        case .large:
            return 18
        case .extraLarge:
            return 20
        }
    }
    
    /// XS: 14, S: 16, M: 18, L: 20, XL: 22
    static var paddingXL:          Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall:
            return 14
        case .small:
            return 16
        case .medium:
            return 18
        case .large:
            return 20
        case .extraLarge:
            return 22
        }
    }
    
    /// XS: 16, S: 18, M: 20, L: 22, XL: 24
    static var padding2XL:         Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall:
            return 16
        case .small:
            return 18
        case .medium:
            return 20
        case .large:
            return 22
        case .extraLarge:
            return 24
        }
    }
    
    /// XS: 18, S: 20, M: 22, L: 24, XL: 26
    static var padding3XL:         Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall:
            return 18
        case .small:
            return 20
        case .medium:
            return 22
        case .large:
            return 24
        case .extraLarge:
            return 26
        }
    }
    
    /// XS: 20, S: 22, M: 24, L: 26, XL: 28
    static var padding4XL:         Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall:
            return 20
        case .small:
            return 22
        case .medium:
            return 24
        case .large:
            return 26
        case .extraLarge:
            return 28
        }
    }
    
    /// XS: 22, S: 24, M: 26, L: 28, XL: 30
    static var padding5XL:         Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall:
            return 22
        case .small:
            return 24
        case .medium:
            return 26
        case .large:
            return 28
        case .extraLarge:
            return 30
        }
    }
    
    /// XS: 32, S: 32, M: 32, L: 32, XL: 32
    static var paddingFixed32:     Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall, .small, .medium, .large, .extraLarge:
            return 32
        }
    }
    
    /// XS: 48, S: 48, M: 48, L: 48, XL: 48
    static var paddingFixed48:     Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall, .small, .medium, .large, .extraLarge:
            return 48
        }
    }
    
    /// XS: 56, S: 56, M: 56, L: 56, XL: 56
    static var paddingFixed56:     Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall, .small, .medium, .large, .extraLarge:
            return 56
        }
    }
    
    /// XS: 72, S: 72, M: 72, L: 72, XL: 72
    static var paddingFixed72:     Self {
        switch ThemeManager.shared.spacingScale {
        case .extraSmall, .small, .medium, .large, .extraLarge:
            return 72
        }
    }
}
