//
//  HeightTokens.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 27.04.2025.
//

import SwiftUI

@MainActor
public extension CGFloat {
    /// XS: 14, S: 18, M: 22, L: 26, XL: 30
    static var height4XS: Self {
        switch FThemeManager.shared.spacingScale {
        case .extraSmall:
            return 14
        case .small:
            return 18
        case .medium:
            return 22
        case .large:
            return 26
        case .extraLarge:
            return 30
        }
    }

    /// XS: 18, S: 22, M: 26, L: 30, XL: 34
    static var height3XS: Self {
        switch FThemeManager.shared.spacingScale {
        case .extraSmall:
            return 18
        case .small:
            return 22
        case .medium:
            return 26
        case .large:
            return 30
        case .extraLarge:
            return 34
        }
    }

    /// XS: 22, S: 26, M: 30, L: 34, XL: 38
    static var height2XS: Self {
        switch FThemeManager.shared.spacingScale {
        case .extraSmall:
            return 22
        case .small:
            return 26
        case .medium:
            return 30
        case .large:
            return 34
        case .extraLarge:
            return 38
        }
    }

    /// XS: 26, S: 30, M: 34, L: 38, XL: 42
    static var heightXS: Self {
        switch FThemeManager.shared.spacingScale {
        case .extraSmall:
            return 26
        case .small:
            return 30
        case .medium:
            return 34
        case .large:
            return 38
        case .extraLarge:
            return 42
        }
    }

    /// XS: 30, S: 34, M: 38, L: 42, XL: 46
    static var heightS: Self {
        switch FThemeManager.shared.spacingScale {
        case .extraSmall:
            return 30
        case .small:
            return 34
        case .medium:
            return 38
        case .large:
            return 42
        case .extraLarge:
            return 46
        }
    }

    /// XS: 34, S: 38, M: 42, L: 46, XL: 50
    static var heightM: Self {
        switch FThemeManager.shared.spacingScale {
        case .extraSmall:
            return 34
        case .small:
            return 38
        case .medium:
            return 42
        case .large:
            return 46
        case .extraLarge:
            return 50
        }
    }

    /// XS: 38, S: 42, M: 46, L: 50, XL: 54
    static var heightL: Self {
        switch FThemeManager.shared.spacingScale {
        case .extraSmall:
            return 38
        case .small:
            return 42
        case .medium:
            return 46
        case .large:
            return 50
        case .extraLarge:
            return 54
        }
    }

    /// XS: 42, S: 46, M: 50, L: 54, XL: 58
    static var heightXL: Self {
        switch FThemeManager.shared.spacingScale {
        case .extraSmall:
            return 42
        case .small:
            return 46
        case .medium:
            return 50
        case .large:
            return 54
        case .extraLarge:
            return 58
        }
    }

    /// XS: 46, S: 50, M: 54, L: 58, XL: 62
    static var height2XL: Self {
        switch FThemeManager.shared.spacingScale {
        case .extraSmall:
            return 46
        case .small:
            return 50
        case .medium:
            return 54
        case .large:
            return 58
        case .extraLarge:
            return 62
        }
    }

    /// XS: 50, S: 54, M: 58, L: 62, XL: 66
    static var height3XL: Self {
        switch FThemeManager.shared.spacingScale {
        case .extraSmall:
            return 50
        case .small:
            return 54
        case .medium:
            return 58
        case .large:
            return 62
        case .extraLarge:
            return 66
        }
    }

    /// XS: 54, S: 58, M: 62, L: 66, XL: 70
    static var height4XL: Self {
        switch FThemeManager.shared.spacingScale {
        case .extraSmall: 54
        case .small: 58
        case .medium: 62
        case .large: 66
        case .extraLarge: 70
        }
    }

    /// XS: 58, S: 62, M: 66, L: 70, XL: 74
    static var height5XL: Self {
        switch FThemeManager.shared.spacingScale {
        case .extraSmall: 58
        case .small: 62
        case .medium: 66
        case .large: 70
        case .extraLarge: 74
        }
    }
}
