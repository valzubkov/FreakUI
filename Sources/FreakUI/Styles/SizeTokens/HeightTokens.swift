//
//  HeightTokens.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 27.04.2025.
//

import SwiftUI

public extension CGFloat {
    /// Small: 18, Medium: 22, Large: 26
    static var height4XS: Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 18
        case .medium:
            return 22
        case .large:
            return 26
        }
    }
    
    /// Small: 22, Medium: 26, Large: 30
    static var height3XS: Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 22
        case .medium:
            return 26
        case .large:
            return 30
        }
    }
    
    /// Small: 26, Medium: 30, Large: 34
    static var height2XS: Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 26
        case .medium:
            return 30
        case .large:
            return 34
        }
    }
    
    /// Small: 30, Medium: 34, Large: 38
    static var heightXS: Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 30
        case .medium:
            return 34
        case .large:
            return 38
        }
    }
    
    /// Small: 34, Medium: 38, Large: 42
    static var heightS: Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 34
        case .medium:
            return 38
        case .large:
            return 42
        }
    }
    
    /// Small: 38, Medium: 42, Large: 46
    static var heightM: Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 38
        case .medium:
            return 42
        case .large:
            return 46
        }
    }
    
    /// Small: 42, Medium: 46, Large: 50
    static var heightL: Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 42
        case .medium:
            return 46
        case .large:
            return 50
        }
    }
    
    /// Small: 46, Medium: 50, Large: 54
    static var heightXL: Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 46
        case .medium:
            return 50
        case .large:
            return 54
        }
    }
    
    /// Small: 50, Medium: 54, Large: 58
    static var height2XL: Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 50
        case .medium:
            return 54
        case .large:
            return 58
        }
    }
    
    /// Small: 54, Medium: 58, Large: 62
    static var height3XL: Self {
        switch ThemeManager.shared.spacingScale {
        case .small:
            return 54
        case .medium:
            return 58
        case .large:
            return 62
        }
    }
}
