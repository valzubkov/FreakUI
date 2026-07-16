//
//  ThemeManager.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 26.04.2025.
//

import SwiftUI

/// Conform your custom theme to this protocol.
///
/// Required parameters:
/// - ``spacingScale``
/// - ``radiusScale``
/// - ``lightPrimaryAccent``
/// - ``darkPrimaryAccent``
///
/// Optional parameters:
/// - ``typography``
/// - ``lightPrimaryGreen``
/// - ``lightPrimaryYellow``
/// - ``lightPrimaryRed``
/// - ``darkPrimaryGreen``
/// - ``darkPrimaryYellow``
/// - ``darkPrimaryRed``
///
/// ----------
/// **Create your custom theme**
///
/// - Option 1: With green, yellow and red colors:
///
/// ```swift
/// struct MyTheme: FreakUITheme {
///    var spacingScale: SpacingScale = .medium
///    var radiusScale: RadiusScale = .medium
///
///    var lightPrimaryAccent: String = "#8FBC8F"
///    var lightPrimaryGreen: String? = "#32CD32"
///    var lightPrimaryYellow: String? = "#DAA520"
///    var lightPrimaryRed: String? = "#8B0000"
///
///    var darkPrimaryAccent: String = "#7FFF00"
///    var darkPrimaryGreen: String? = "#98FB98"
///    var darkPrimaryYellow: String? = "#F0E68C"
///    var darkPrimaryRed: String? = "#B22222"
/// }
///```
///
/// - Option 2: With only required parameters:
///
/// ```swift
/// struct MyTheme: FreakUITheme {
///    var spacingScale: SpacingScale = .medium
///    var radiusScale: RadiusScale = .medium
///
///    var lightPrimaryAccent: String = "#8FBC8F"
///    var lightPrimaryGreen: String? = nil
///    var lightPrimaryYellow: String? = nil
///    var lightPrimaryRed: String? = nil
///
///    var darkPrimaryAccent: String = "#7FFF00"
///    var darkPrimaryGreen: String? = nil
///    var darkPrimaryYellow: String? = nil
///    var darkPrimaryRed: String? = nil
/// }
///```
///
/// > Note:
/// In that case, `.primaryGreen`, `.primaryYellow` and `.primaryRed` colors will use default values from FreakUI library
///
///----------
/// **Add the instance of your custom theme to your main app initializer**
///
/// ```swift
/// init() {
///    ThemeManager.shared.configure(with: MyTheme())
/// }
///```
public protocol FreakUITheme {
    var spacingScale:          SpacingScale    { get }
    var radiusScale:           RadiusScale     { get }
    var typography:            FreakTypography { get }
    
    var lightPrimaryAccent:    String          { get }
    var lightPrimaryGreen:     String?         { get }
    var lightPrimaryYellow:    String?         { get }
    var lightPrimaryRed:       String?         { get }
    
    var darkPrimaryAccent:     String          { get }
    var darkPrimaryGreen:      String?         { get }
    var darkPrimaryYellow:     String?         { get }
    var darkPrimaryRed:        String?         { get }
}

public extension FreakUITheme {
    var typography: FreakTypography { .system }
}

public final class ThemeManager {
    nonisolated(unsafe) public static let shared = ThemeManager()
    
    private init() {}
    
    public private(set) var currentTheme: FreakUITheme?
    
    public var spacingScale: SpacingScale {
        currentTheme?.spacingScale ?? .medium
    }
    
    public var radiusScale: RadiusScale {
        currentTheme?.radiusScale ?? .medium
    }

    public var typography: FreakTypography {
        currentTheme?.typography ?? .system
    }
}

extension ThemeManager {
    public var lightAccent:    Color {
        guard let theme = currentTheme else {
            return AccentColors.LightAccent
        }
        return Color(hex: theme.lightPrimaryAccent)
    }
    
    public var lightGreen:     Color {
        guard let theme = currentTheme,
              let hex = theme.lightPrimaryGreen else {
            return AccentColors.LightGreen
        }
        return Color(hex: hex)
    }
    
    public var lightYellow:    Color {
        guard let theme = currentTheme,
              let hex = theme.lightPrimaryYellow else {
            return AccentColors.LightYellow
        }
        return Color(hex: hex)
    }
    
    public var lightRed:       Color {
        guard let theme = currentTheme,
              let hex = theme.lightPrimaryRed else {
            return AccentColors.LightRed
        }
        return Color(hex: hex)
    }
}

extension ThemeManager {
    public var darkAccent:     Color {
        guard let theme = currentTheme else {
            return AccentColors.DarkAccent
        }
        return Color(hex: theme.darkPrimaryAccent)
    }
    
    public var darkGreen:      Color {
        guard let theme = currentTheme,
              let hex = theme.darkPrimaryGreen else {
            return AccentColors.DarkGreen
        }
        return Color(hex: hex)
    }
    
    public var darkYellow:     Color {
        guard let theme = currentTheme,
              let hex = theme.darkPrimaryYellow else {
            return AccentColors.DarkYellow
        }
        return Color(hex: hex)
    }
    
    public var darkRed:        Color {
        guard let theme = currentTheme,
              let hex = theme.darkPrimaryRed else {
            return AccentColors.DarkRed
        }
        return Color(hex: hex)
    }
}

@MainActor
extension ThemeManager {
    /// Activates a FreakUI theme for the current process.
    ///
    /// Register any client-owned custom font files before calling this method.
    /// On iOS, configuration also applies the theme's text family to native
    /// navigation titles, navigation buttons, back buttons, and tab labels.
    /// Call this method before constructing the first app view so UIKit can
    /// apply those appearance values when its bars enter the view hierarchy.
    public func configure(with theme: FreakUITheme) {
        let requiredColors = [
            ("Light Accent", theme.lightPrimaryAccent),
            ("Dark Accent", theme.darkPrimaryAccent)
        ]
        
        let optionalColors = [
            ("Light Green", theme.lightPrimaryGreen),
            ("Light Yellow", theme.lightPrimaryYellow),
            ("Light Red", theme.lightPrimaryRed),
            ("Dark Green", theme.darkPrimaryGreen),
            ("Dark Yellow", theme.darkPrimaryYellow),
            ("Dark Red", theme.darkPrimaryRed)
        ]
        .compactMap { name, hex -> (String, String)? in
            guard let hex = hex else { return nil }
            return (name, hex)
        }
        
        let invalidRequiredColors = requiredColors.filter { !isValidHex($0.1) }
        
        let invalidOptionalColors = optionalColors.filter { !isValidHex($0.1) }
        
        if !invalidRequiredColors.isEmpty || !invalidOptionalColors.isEmpty {
            print("----------- FreakUI ------------")
            print("⚠️ Problem              : Invalid HEX values found:")
            
            if !invalidRequiredColors.isEmpty {
                print("   Required colors:")
                invalidRequiredColors.forEach { name, hex in
                    print("   • \(name): \(hex)")
                }
            }
            
            if !invalidOptionalColors.isEmpty {
                print("   Optional colors:")
                invalidOptionalColors.forEach { name, hex in
                    print("   • \(name): \(hex)")
                }
            }
            
            print("✅ Temporary solution   : Default colors from FreakUI library are being used.")
            print("💡 What to do           : Provide correct HEX values (format: #RRGGBB or #RGB).")
            print("--------------------------------")
            
            return
        }
        
        self.currentTheme = theme

        #if os(iOS)
        FreakNativeTypography.configure()
        #endif

        #if DEBUG
        let invalidFontFaces = FreakFontResolver.invalidCustomFaceNames(in: theme.typography)

        if !invalidFontFaces.isEmpty {
            print("----------- FreakUI ------------")
            print("⚠️ Problem              : Custom font faces are unavailable:")
            invalidFontFaces.forEach { print("   • \($0)") }
            print("✅ Temporary solution   : Matching system font recipes are being used.")
            print("💡 What to do           : Register the client app font files before configuring ThemeManager.")
            print("--------------------------------")
        }
        #endif
    }
    
    private func isValidHex(_ hex: String) -> Bool {
        let hexPattern = "^#([A-Fa-f0-9]{6}|[A-Fa-f0-9]{3})$"
        let hexPredicate = NSPredicate(format: "SELF MATCHES %@", hexPattern)
        return hexPredicate.evaluate(with: hex)
    }
}
