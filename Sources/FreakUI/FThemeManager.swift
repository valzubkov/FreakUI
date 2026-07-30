//
//  FThemeManager.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 26.04.2025.
//

import SwiftUI

/// Defines the application-wide FreakUI theme.
///
/// A minimal theme supplies spacing and radius scales plus light and dark
/// primary accent colors. Every other property has a FreakUI default.
/// Theme colors accept opaque `#RGB` or `#RRGGBB` hexadecimal strings.
///
/// ```swift
/// struct AppTheme: FTheme {
///     let spacingScale: FSpacingScale = .medium
///     let radiusScale: FRadiusScale = .medium
///     let lightPrimaryAccent = "#1E506C"
///     let darkPrimaryAccent = "#1FAEFF"
/// }
///
/// FThemeManager.shared.configure(with: AppTheme())
/// ```
public protocol FTheme: Sendable {
    /// Application-wide spacing density.
    var spacingScale: FSpacingScale { get }
    /// Application-wide corner-roundness scale.
    var radiusScale: FRadiusScale { get }
    /// Independent text and number font-family configuration.
    var typography: FTypography { get }

    /// Required opaque Light Mode accent hex string.
    var lightPrimaryAccent: String { get }
    /// Optional Light Mode green semantic hex string.
    var lightPrimaryGreen: String? { get }
    /// Optional Light Mode yellow semantic hex string.
    var lightPrimaryYellow: String? { get }
    /// Optional Light Mode red semantic hex string.
    var lightPrimaryRed: String? { get }
    /// Optional Light Mode primary-background hex string.
    var lightPrimaryBackground: String? { get }
    /// Optional Light Mode secondary-background hex string.
    var lightSecondaryBackground: String? { get }
    /// Optional Light Mode tertiary-background hex string.
    var lightTertiaryBackground: String? { get }
    /// Optional Light Mode primary-foreground hex string.
    var lightPrimaryFont: String? { get }
    /// Optional Light Mode secondary-foreground hex string.
    var lightSecondaryFont: String? { get }
    /// Optional Light Mode tertiary-foreground hex string.
    var lightTertiaryFont: String? { get }

    /// Required opaque Dark Mode accent hex string.
    var darkPrimaryAccent: String { get }
    /// Optional Dark Mode green semantic hex string.
    var darkPrimaryGreen: String? { get }
    /// Optional Dark Mode yellow semantic hex string.
    var darkPrimaryYellow: String? { get }
    /// Optional Dark Mode red semantic hex string.
    var darkPrimaryRed: String? { get }
    /// Optional Dark Mode primary-background hex string.
    var darkPrimaryBackground: String? { get }
    /// Optional Dark Mode secondary-background hex string.
    var darkSecondaryBackground: String? { get }
    /// Optional Dark Mode tertiary-background hex string.
    var darkTertiaryBackground: String? { get }
    /// Optional Dark Mode primary-foreground hex string.
    var darkPrimaryFont: String? { get }
    /// Optional Dark Mode secondary-foreground hex string.
    var darkSecondaryFont: String? { get }
    /// Optional Dark Mode tertiary-foreground hex string.
    var darkTertiaryFont: String? { get }
}

public extension FTheme {
    var typography: FTypography { .system }

    var lightPrimaryGreen: String? { nil }
    var lightPrimaryYellow: String? { nil }
    var lightPrimaryRed: String? { nil }
    var lightPrimaryBackground: String? { nil }
    var lightSecondaryBackground: String? { nil }
    var lightTertiaryBackground: String? { nil }
    var lightPrimaryFont: String? { nil }
    var lightSecondaryFont: String? { nil }
    var lightTertiaryFont: String? { nil }

    var darkPrimaryGreen: String? { nil }
    var darkPrimaryYellow: String? { nil }
    var darkPrimaryRed: String? { nil }
    var darkPrimaryBackground: String? { nil }
    var darkSecondaryBackground: String? { nil }
    var darkTertiaryBackground: String? { nil }
    var darkPrimaryFont: String? { nil }
    var darkSecondaryFont: String? { nil }
    var darkTertiaryFont: String? { nil }
}

/// Stores and resolves the active FreakUI theme.
@MainActor
public final class FThemeManager {
    /// Shared process-wide theme manager.
    public static let shared = FThemeManager()

    private var currentTheme: (any FTheme)?

    private init() {}

    /// Active spacing scale, or the FreakUI default before configuration.
    public var spacingScale: FSpacingScale {
        currentTheme?.spacingScale ?? .medium
    }

    /// Active radius scale, or the FreakUI default before configuration.
    public var radiusScale: FRadiusScale {
        currentTheme?.radiusScale ?? .medium
    }

    /// Active typography, or the system FreakUI typography before configuration.
    public var typography: FTypography {
        currentTheme?.typography ?? .system
    }

    /// Resolved Light Mode accent color.
    public var lightAccent: Color {
        resolvedColor(currentTheme?.lightPrimaryAccent, fallback: AccentColors.lightAccent)
    }

    /// Resolved Light Mode green semantic color.
    public var lightGreen: Color {
        resolvedColor(currentTheme?.lightPrimaryGreen, fallback: AccentColors.lightGreen)
    }

    /// Resolved Light Mode yellow semantic color.
    public var lightYellow: Color {
        resolvedColor(currentTheme?.lightPrimaryYellow, fallback: AccentColors.lightYellow)
    }

    /// Resolved Light Mode red semantic color.
    public var lightRed: Color {
        resolvedColor(currentTheme?.lightPrimaryRed, fallback: AccentColors.lightRed)
    }

    /// Resolved Light Mode primary background.
    public var lightPrimaryBackground: Color {
        resolvedColor(currentTheme?.lightPrimaryBackground, fallback: BackgroundColors.primaryLightBackground)
    }

    /// Resolved Light Mode secondary background.
    public var lightSecondaryBackground: Color {
        resolvedColor(currentTheme?.lightSecondaryBackground, fallback: BackgroundColors.secondaryLightBackground)
    }

    /// Resolved Light Mode tertiary background.
    public var lightTertiaryBackground: Color {
        resolvedColor(currentTheme?.lightTertiaryBackground, fallback: BackgroundColors.tertiaryLightBackground)
    }

    /// Resolved Light Mode primary foreground.
    public var lightPrimaryFont: Color {
        resolvedColor(currentTheme?.lightPrimaryFont, fallback: FontColors.primaryBlackFont)
    }

    /// Resolved Light Mode secondary foreground.
    public var lightSecondaryFont: Color {
        resolvedColor(currentTheme?.lightSecondaryFont, fallback: FontColors.secondaryBlackFont)
    }

    /// Resolved Light Mode tertiary foreground.
    public var lightTertiaryFont: Color {
        resolvedColor(currentTheme?.lightTertiaryFont, fallback: FontColors.tertiaryBlackFont)
    }

    /// Resolved Dark Mode accent color.
    public var darkAccent: Color {
        resolvedColor(currentTheme?.darkPrimaryAccent, fallback: AccentColors.darkAccent)
    }

    /// Resolved Dark Mode green semantic color.
    public var darkGreen: Color {
        resolvedColor(currentTheme?.darkPrimaryGreen, fallback: AccentColors.darkGreen)
    }

    /// Resolved Dark Mode yellow semantic color.
    public var darkYellow: Color {
        resolvedColor(currentTheme?.darkPrimaryYellow, fallback: AccentColors.darkYellow)
    }

    /// Resolved Dark Mode red semantic color.
    public var darkRed: Color {
        resolvedColor(currentTheme?.darkPrimaryRed, fallback: AccentColors.darkRed)
    }

    /// Resolved Dark Mode primary background.
    public var darkPrimaryBackground: Color {
        resolvedColor(currentTheme?.darkPrimaryBackground, fallback: BackgroundColors.primaryDarkBackground)
    }

    /// Resolved Dark Mode secondary background.
    public var darkSecondaryBackground: Color {
        resolvedColor(currentTheme?.darkSecondaryBackground, fallback: BackgroundColors.secondaryDarkBackground)
    }

    /// Resolved Dark Mode tertiary background.
    public var darkTertiaryBackground: Color {
        resolvedColor(currentTheme?.darkTertiaryBackground, fallback: BackgroundColors.tertiaryDarkBackground)
    }

    /// Resolved Dark Mode primary foreground.
    public var darkPrimaryFont: Color {
        resolvedColor(currentTheme?.darkPrimaryFont, fallback: FontColors.primaryWhiteFont)
    }

    /// Resolved Dark Mode secondary foreground.
    public var darkSecondaryFont: Color {
        resolvedColor(currentTheme?.darkSecondaryFont, fallback: FontColors.secondaryWhiteFont)
    }

    /// Resolved Dark Mode tertiary foreground.
    public var darkTertiaryFont: Color {
        resolvedColor(currentTheme?.darkTertiaryFont, fallback: FontColors.tertiaryWhiteFont)
    }

    /// Activates a FreakUI theme for the current process.
    ///
    /// Register client-owned font files before calling this method. Invalid
    /// colors and unavailable font faces use FreakUI defaults and produce
    /// diagnostics in debug builds.
    public func configure(with theme: any FTheme) {
        reportInvalidColors(in: theme)
        currentTheme = theme

        #if os(iOS)
        FNativeTypography.configure()
        #endif

        #if DEBUG
        let invalidFontFaces = FFontResolver.invalidCustomFaceNames(in: theme.typography)

        if !invalidFontFaces.isEmpty {
            print("----------- FreakUI ------------")
            print("⚠️ Problem              : Custom font faces are unavailable:")
            invalidFontFaces.forEach { print("   • \($0)") }
            print("✅ Temporary solution   : Matching system font recipes are being used.")
            print("💡 What to do           : Register client font files before configuring FThemeManager.")
            print("--------------------------------")
        }

        reportLowContrastPairs(in: theme)
        #endif
    }
}

private extension FThemeManager {
    func resolvedColor(_ hex: String?, fallback: Color) -> Color {
        guard let hex, Self.isValidThemeHex(hex) else { return fallback }
        return Color(hex: hex)
    }

    func resolvedHex(_ hex: String?, fallback: String) -> String {
        guard let hex, Self.isValidThemeHex(hex) else { return fallback }
        return hex
    }

    static func isValidThemeHex(_ hex: String) -> Bool {
        hex.range(
            of: "^#([A-Fa-f0-9]{3}|[A-Fa-f0-9]{6})$",
            options: .regularExpression
        ) != nil
    }

    func reportInvalidColors(in theme: any FTheme) {
        #if DEBUG
        let required = [
            ("Light Accent", theme.lightPrimaryAccent),
            ("Dark Accent", theme.darkPrimaryAccent)
        ]
        let optional: [(String, String?)] = [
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

        let invalidRequired = required.filter { !Self.isValidThemeHex($0.1) }
        let invalidOptional = optional.compactMap { name, value -> (String, String)? in
            guard let value, !Self.isValidThemeHex(value) else { return nil }
            return (name, value)
        }

        guard !invalidRequired.isEmpty || !invalidOptional.isEmpty else { return }

        print("----------- FreakUI ------------")
        print("⚠️ Problem              : Invalid HEX values found:")
        invalidRequired.forEach { print("   • \($0.0): \($0.1)") }
        invalidOptional.forEach { print("   • \($0.0): \($0.1)") }
        print("✅ Temporary solution   : Each invalid color uses its FreakUI default.")
        print("💡 What to do           : Use opaque #RGB or #RRGGBB values.")
        print("--------------------------------")
        #endif
    }

    #if DEBUG
    func reportLowContrastPairs(in theme: any FTheme) {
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
                    let ratio = FColorContrast.ratio(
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
        print("💡 What to do           : Adjust the theme palette or reserve the pair for decoration.")
        print("--------------------------------")
    }
    #endif
}
