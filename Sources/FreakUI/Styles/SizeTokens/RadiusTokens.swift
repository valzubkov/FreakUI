//
//  RadiusTokens.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 27.04.2025.
//

import SwiftUI

/// Controls application-wide FreakUI corner roundness.
public enum FRadiusScale: CaseIterable, Sendable, Equatable {
    case none
    case extraSmall
    case small
    case medium
    case large
    case extraLarge
    case rounded
}

@MainActor
public extension CGFloat {
    /// XS: 0, S: 0, M: 0, L: 0, XL: 0
    static var radiusNone: Self {
        switch FThemeManager.shared.radiusScale {
        case .none, .extraSmall, .small, .medium, .large, .extraLarge, .rounded:
            return 0
        }
    }

    /// XS: 1, S: 1, M: 1, L: 1, XL: 1
    static var radiusFixed1: Self {
        switch FThemeManager.shared.radiusScale {
        case .none, .extraSmall, .small, .medium, .large, .extraLarge, .rounded:
            return 1
        }
    }

    /// XS: 6, S: 8, M: 16, L: 24, XL: 28
    static var radiusStandard: Self {
        switch FThemeManager.shared.radiusScale {
        case .none:
            return 0
        case .extraSmall:
            return 6
        case .small:
            return 8
        case .medium:
            return 16
        case .large:
            return 24
        case .extraLarge:
            return 28
        case .rounded:
            return 100
        }
    }

    /// XS: 0, S: 2, M: 4, L: 6, XL: 8
    static var radius4XS: Self {
        switch FThemeManager.shared.radiusScale {
        case .none:
            return 0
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
        case .rounded:
            return 100
        }
    }

    /// XS: 2, S: 4, M: 6, L: 8, XL: 10
    static var radius3XS: Self {
        switch FThemeManager.shared.radiusScale {
        case .none:
            return 0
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
        case .rounded:
            return 100
        }
    }

    /// XS: 4, S: 6, M: 8, L: 10, XL: 12
    static var radius2XS: Self {
        switch FThemeManager.shared.radiusScale {
        case .none:
            return 0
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
        case .rounded:
            return 100
        }
    }

    /// XS: 6, S: 8, M: 10, L: 12, XL: 14
    static var radiusXS: Self {
        switch FThemeManager.shared.radiusScale {
        case .none:
            return 0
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
        case .rounded:
            return 100
        }
    }

    /// XS: 8, S: 10, M: 12, L: 14, XL: 16
    static var radiusS: Self {
        switch FThemeManager.shared.radiusScale {
        case .none:
            return 0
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
        case .rounded:
            return 100
        }
    }

    /// XS: 10, S: 12, M: 14, L: 16, XL: 18
    static var radiusM: Self {
        switch FThemeManager.shared.radiusScale {
        case .none:
            return 0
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
        case .rounded:
            return 100
        }
    }

    /// XS: 12, S: 14, M: 16, L: 18, XL: 20
    static var radiusL: Self {
        switch FThemeManager.shared.radiusScale {
        case .none:
            return 0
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
        case .rounded:
            return 100
        }
    }

    /// XS: 14, S: 16, M: 18, L: 20, XL: 22
    static var radiusXL: Self {
        switch FThemeManager.shared.radiusScale {
        case .none:
            return 0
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
        case .rounded:
            return 100
        }
    }

    /// XS: 16, S: 18, M: 20, L: 22, XL: 24
    static var radius2XL: Self {
        switch FThemeManager.shared.radiusScale {
        case .none: 0
        case .extraSmall: 16
        case .small: 18
        case .medium: 20
        case .large: 22
        case .extraLarge: 24
        case .rounded: 100
        }
    }

    /// XS: 18, S: 20, M: 22, L: 24, XL: 26
    static var radius3XL: Self {
        switch FThemeManager.shared.radiusScale {
        case .none: 0
        case .extraSmall: 18
        case .small: 20
        case .medium: 22
        case .large: 24
        case .extraLarge: 26
        case .rounded: 100
        }
    }

    /// XS: 20, S: 22, M: 24, L: 26, XL: 28
    static var radius4XL: Self {
        switch FThemeManager.shared.radiusScale {
        case .none: 0
        case .extraSmall: 20
        case .small: 22
        case .medium: 24
        case .large: 26
        case .extraLarge: 28
        case .rounded: 100
        }
    }

    /// XS: 22, S: 24, M: 26, L: 28, XL: 30
    static var radius5XL: Self {
        switch FThemeManager.shared.radiusScale {
        case .none: 0
        case .extraSmall: 22
        case .small: 24
        case .medium: 26
        case .large: 28
        case .extraLarge: 30
        case .rounded: 100
        }
    }

    /// XS: 32, S: 32, M: 32, L: 32, XL: 32
    static var radiusFixed32: Self {
        switch FThemeManager.shared.radiusScale {
        case .none, .extraSmall, .small, .medium, .large, .extraLarge, .rounded:
            return 32
        }
    }

    /// XS: 48, S: 48, M: 48, L: 48, XL: 48
    static var radiusFixed48: Self {
        switch FThemeManager.shared.radiusScale {
        case .none, .extraSmall, .small, .medium, .large, .extraLarge, .rounded:
            return 48
        }
    }
}
