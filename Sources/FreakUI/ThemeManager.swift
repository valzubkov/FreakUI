//
//  ThemeManager.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 26.04.2025.
//

import SwiftUI

public enum SpacingScale {
    case small
    case medium
    case large
}

public enum RadiusScale {
    case small
    case medium
    case large
}

public protocol FreakUITheme {
    var lightAccentHex: String { get }
    var darkAccentHex: String { get }
    var spacingScale: SpacingScale { get }
    var radiusScale: RadiusScale { get }
}

public final class ThemeManager {
    public static let shared = ThemeManager()
    
    private init() {}
    
    public private(set) var currentTheme: FreakUITheme?
    
    public var lightAccent: Color {
        guard let theme = currentTheme else {
            return AccentColors.LightAccent
        }
        return Color(hex: theme.lightAccentHex)
    }
    
    public var darkAccent: Color {
        guard let theme = currentTheme else {
            return AccentColors.DarkAccent
        }
        return Color(hex: theme.darkAccentHex)
    }
    
    public var spacingScale: SpacingScale {
        currentTheme?.spacingScale ?? .medium
    }
    
    public var radiusScale: RadiusScale {
        currentTheme?.radiusScale ?? .medium
    }
}

extension ThemeManager {
    public func configure(with theme: FreakUITheme) {
        guard isValidHex(theme.lightAccentHex),
              isValidHex(theme.darkAccentHex) else {
            
            print("--------------------------------")
            print("----------- FreakUI ------------")
            print("⚠️ Problem              : String HEX values provided for accent colors are invalid (\(theme.lightAccentHex), \(theme.darkAccentHex))")
            print("✅ Temporary solution   : Default accent colors from FreakUI library are being used.")
            print("💡 What to do           : Provide correct String HEX values for accent colors (format: #RRGGBB or #RGB).")
            print("--------------------------------")
            
            return
        }
        self.currentTheme = theme
    }
}

extension ThemeManager {
    private func isValidHex(_ hex: String) -> Bool {
        let hexPattern = "^#([A-Fa-f0-9]{6}|[A-Fa-f0-9]{3})$"
        let hexPredicate = NSPredicate(format: "SELF MATCHES %@", hexPattern)
        return hexPredicate.evaluate(with: hex)
    }
}
