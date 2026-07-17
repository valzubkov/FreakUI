//
//  ThemeManager.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 26.04.2025.
//

import SwiftUI

#if os(iOS)
import UIKit
#endif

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
/// - Light and dark primary, secondary, and tertiary backgrounds
/// - Light and dark primary, secondary, and tertiary foregrounds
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
///
///    // Omit any of these properties to keep the FreakUI default.
///    var lightPrimaryBackground: String? = "#F0F0F0"
///    var lightSecondaryBackground: String? = "#F8F8F8"
///    var lightTertiaryBackground: String? = "#FFFFFF"
///
///    var darkPrimaryBackground: String? = "#080A0C"
///    var darkSecondaryBackground: String? = "#171B20"
///    var darkTertiaryBackground: String? = "#292F36"
///
///    var lightPrimaryFont: String? = "#161A1E"
///    var lightSecondaryFont: String? = "#54585A"
///    var lightTertiaryFont: String? = "#666A6C"
///
///    var darkPrimaryFont: String? = "#F0EEED"
///    var darkSecondaryFont: String? = "#AAACAF"
///    var darkTertiaryFont: String? = "#929598"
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

    var lightPrimaryBackground:   String?      { get }
    var lightSecondaryBackground: String?      { get }
    var lightTertiaryBackground:  String?      { get }

    var lightPrimaryFont:      String?         { get }
    var lightSecondaryFont:    String?         { get }
    var lightTertiaryFont:     String?         { get }
    
    var darkPrimaryAccent:     String          { get }
    var darkPrimaryGreen:      String?         { get }
    var darkPrimaryYellow:     String?         { get }
    var darkPrimaryRed:        String?         { get }

    var darkPrimaryBackground:   String?       { get }
    var darkSecondaryBackground: String?       { get }
    var darkTertiaryBackground:  String?       { get }

    var darkPrimaryFont:       String?         { get }
    var darkSecondaryFont:     String?         { get }
    var darkTertiaryFont:      String?         { get }
}

public extension FreakUITheme {
    var typography: FreakTypography { .system }

    var lightPrimaryBackground: String? { nil }
    var lightSecondaryBackground: String? { nil }
    var lightTertiaryBackground: String? { nil }

    var lightPrimaryFont: String? { nil }
    var lightSecondaryFont: String? { nil }
    var lightTertiaryFont: String? { nil }

    var darkPrimaryBackground: String? { nil }
    var darkSecondaryBackground: String? { nil }
    var darkTertiaryBackground: String? { nil }

    var darkPrimaryFont: String? { nil }
    var darkSecondaryFont: String? { nil }
    var darkTertiaryFont: String? { nil }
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
    public var lightAccent: Color {
        resolvedColor(
            currentTheme?.lightPrimaryAccent,
            fallback: AccentColors.LightAccent
        )
    }
    
    public var lightGreen: Color {
        resolvedColor(
            currentTheme?.lightPrimaryGreen,
            fallback: AccentColors.LightGreen
        )
    }
    
    public var lightYellow: Color {
        resolvedColor(
            currentTheme?.lightPrimaryYellow,
            fallback: AccentColors.LightYellow
        )
    }
    
    public var lightRed: Color {
        resolvedColor(
            currentTheme?.lightPrimaryRed,
            fallback: AccentColors.LightRed
        )
    }

    public var lightPrimaryBackground: Color {
        resolvedColor(
            currentTheme?.lightPrimaryBackground,
            fallback: BackgroundColors.PrimaryLightBackground
        )
    }

    public var lightSecondaryBackground: Color {
        resolvedColor(
            currentTheme?.lightSecondaryBackground,
            fallback: BackgroundColors.SecondaryLightBackground
        )
    }

    public var lightTertiaryBackground: Color {
        resolvedColor(
            currentTheme?.lightTertiaryBackground,
            fallback: BackgroundColors.TertiaryLightBackground
        )
    }

    public var lightPrimaryFont: Color {
        resolvedColor(
            currentTheme?.lightPrimaryFont,
            fallback: FontColors.PrimaryBlackFont
        )
    }

    public var lightSecondaryFont: Color {
        resolvedColor(
            currentTheme?.lightSecondaryFont,
            fallback: FontColors.SecondaryBlackFont
        )
    }

    public var lightTertiaryFont: Color {
        resolvedColor(
            currentTheme?.lightTertiaryFont,
            fallback: FontColors.TertiaryBlackFont
        )
    }
}

extension ThemeManager {
    public var darkAccent: Color {
        resolvedColor(
            currentTheme?.darkPrimaryAccent,
            fallback: AccentColors.DarkAccent
        )
    }
    
    public var darkGreen: Color {
        resolvedColor(
            currentTheme?.darkPrimaryGreen,
            fallback: AccentColors.DarkGreen
        )
    }
    
    public var darkYellow: Color {
        resolvedColor(
            currentTheme?.darkPrimaryYellow,
            fallback: AccentColors.DarkYellow
        )
    }
    
    public var darkRed: Color {
        resolvedColor(
            currentTheme?.darkPrimaryRed,
            fallback: AccentColors.DarkRed
        )
    }

    public var darkPrimaryBackground: Color {
        resolvedColor(
            currentTheme?.darkPrimaryBackground,
            fallback: BackgroundColors.PrimaryDarkBackground
        )
    }

    public var darkSecondaryBackground: Color {
        resolvedColor(
            currentTheme?.darkSecondaryBackground,
            fallback: BackgroundColors.SecondaryDarkBackground
        )
    }

    public var darkTertiaryBackground: Color {
        resolvedColor(
            currentTheme?.darkTertiaryBackground,
            fallback: BackgroundColors.TertiaryDarkBackground
        )
    }

    public var darkPrimaryFont: Color {
        resolvedColor(
            currentTheme?.darkPrimaryFont,
            fallback: FontColors.PrimaryWhiteFont
        )
    }

    public var darkSecondaryFont: Color {
        resolvedColor(
            currentTheme?.darkSecondaryFont,
            fallback: FontColors.SecondaryWhiteFont
        )
    }

    public var darkTertiaryFont: Color {
        resolvedColor(
            currentTheme?.darkTertiaryFont,
            fallback: FontColors.TertiaryWhiteFont
        )
    }
}

private extension ThemeManager {
    func resolvedColor(_ hex: String?, fallback: Color) -> Color {
        guard let hex, isValidHex(hex) else {
            return fallback
        }

        return Color(hex: hex)
    }

    func resolvedHex(_ hex: String?, fallback: String) -> String {
        guard let hex, isValidHex(hex) else {
            return fallback
        }

        return hex
    }

    func isValidHex(_ hex: String) -> Bool {
        let hexPattern = "^#([A-Fa-f0-9]{6}|[A-Fa-f0-9]{3})$"
        let hexPredicate = NSPredicate(format: "SELF MATCHES %@", hexPattern)
        return hexPredicate.evaluate(with: hex)
    }
}

@MainActor
extension ThemeManager {
    /// Activates a FreakUI theme for the current process.
    ///
    /// Register any client-owned custom font files before calling this method.
    /// On iOS, configuration seeds native navigation typography and colors,
    /// plus tab typography, before the first app view is constructed. FreakUI
    /// navigation modifiers also reapply the destination-specific appearance
    /// after SwiftUI configures each destination.
    public func configure(with theme: FreakUITheme) {
        let requiredColors = [
            ("Light Accent", theme.lightPrimaryAccent),
            ("Dark Accent", theme.darkPrimaryAccent)
        ]
        
        let optionalColorCandidates: [(String, String?)] = [
            ("Light Green", theme.lightPrimaryGreen),
            ("Light Yellow", theme.lightPrimaryYellow),
            ("Light Red", theme.lightPrimaryRed),
            ("Light Primary Background", theme.lightPrimaryBackground),
            ("Light Secondary Background", theme.lightSecondaryBackground),
            ("Light Tertiary Background", theme.lightTertiaryBackground),
            ("Light Primary Font", theme.lightPrimaryFont),
            ("Light Secondary Font", theme.lightSecondaryFont),
            ("Light Tertiary Font", theme.lightTertiaryFont),
            ("Dark Green", theme.darkPrimaryGreen),
            ("Dark Yellow", theme.darkPrimaryYellow),
            ("Dark Red", theme.darkPrimaryRed),
            ("Dark Primary Background", theme.darkPrimaryBackground),
            ("Dark Secondary Background", theme.darkSecondaryBackground),
            ("Dark Tertiary Background", theme.darkTertiaryBackground),
            ("Dark Primary Font", theme.darkPrimaryFont),
            ("Dark Secondary Font", theme.darkSecondaryFont),
            ("Dark Tertiary Font", theme.darkTertiaryFont)
        ]

        let optionalColors: [(String, String)] = optionalColorCandidates.compactMap { name, hex in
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
            
            print("✅ Temporary solution   : Each invalid color uses its FreakUI default.")
            print("💡 What to do           : Provide correct HEX values (format: #RRGGBB or #RGB).")
            print("--------------------------------")
        }
        
        self.currentTheme = theme

        #if os(iOS)
        let navigationAccentColor = UIColor(
            light: UIColor(self.lightAccent),
            dark: UIColor(self.darkAccent)
        )

        FreakNativeTypography.configure(
            navigationForegroundColor: navigationAccentColor,
            navigationTintColor: navigationAccentColor
        )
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

        reportLowContrastPairs(in: theme)
        #endif
    }

    #if DEBUG
    private func reportLowContrastPairs(in theme: FreakUITheme) {
        let schemes = [
            (
                name: "Light",
                foregrounds: [
                    ("Primary Font", resolvedHex(theme.lightPrimaryFont, fallback: FontColors.primaryBlackHex)),
                    ("Secondary Font", resolvedHex(theme.lightSecondaryFont, fallback: FontColors.secondaryBlackHex)),
                    ("Tertiary Font", resolvedHex(theme.lightTertiaryFont, fallback: FontColors.tertiaryBlackHex))
                ],
                backgrounds: [
                    ("Primary Background", resolvedHex(theme.lightPrimaryBackground, fallback: BackgroundColors.primaryLightHex)),
                    ("Secondary Background", resolvedHex(theme.lightSecondaryBackground, fallback: BackgroundColors.secondaryLightHex)),
                    ("Tertiary Background", resolvedHex(theme.lightTertiaryBackground, fallback: BackgroundColors.tertiaryLightHex))
                ]
            ),
            (
                name: "Dark",
                foregrounds: [
                    ("Primary Font", resolvedHex(theme.darkPrimaryFont, fallback: FontColors.primaryWhiteHex)),
                    ("Secondary Font", resolvedHex(theme.darkSecondaryFont, fallback: FontColors.secondaryWhiteHex)),
                    ("Tertiary Font", resolvedHex(theme.darkTertiaryFont, fallback: FontColors.tertiaryWhiteHex))
                ],
                backgrounds: [
                    ("Primary Background", resolvedHex(theme.darkPrimaryBackground, fallback: BackgroundColors.primaryDarkHex)),
                    ("Secondary Background", resolvedHex(theme.darkSecondaryBackground, fallback: BackgroundColors.secondaryDarkHex)),
                    ("Tertiary Background", resolvedHex(theme.darkTertiaryBackground, fallback: BackgroundColors.tertiaryDarkHex))
                ]
            )
        ]

        let failures = schemes.flatMap { scheme in
            scheme.foregrounds.flatMap { foreground in
                scheme.backgrounds.compactMap { background -> String? in
                    let ratio = FreakColorContrast.ratio(
                        foreground: foreground.1,
                        background: background.1
                    )

                    guard ratio < 4.5 else { return nil }

                    return "   • \(scheme.name) \(foreground.0) on \(background.0): \(String(format: "%.2f", ratio)):1"
                }
            }
        }

        guard !failures.isEmpty else { return }

        print("----------- FreakUI ------------")
        print("⚠️ Problem              : Foreground/background contrast below 4.5:1:")
        failures.forEach { print($0) }
        print("💡 What to do           : Adjust the theme palette or reserve the affected pair for non-text decoration.")
        print("--------------------------------")
    }

    #endif
}
