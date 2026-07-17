import SwiftUI
import XCTest
@testable import FreakUI

private struct MinimalTheme: FreakUITheme {
    var spacingScale: SpacingScale = .medium
    var radiusScale: RadiusScale = .medium

    var lightPrimaryAccent = "#123456"
    var lightPrimaryGreen: String?
    var lightPrimaryYellow: String?
    var lightPrimaryRed: String?

    var darkPrimaryAccent = "#ABCDEF"
    var darkPrimaryGreen: String?
    var darkPrimaryYellow: String?
    var darkPrimaryRed: String?
}

private struct CustomPaletteTheme: FreakUITheme {
    var spacingScale: SpacingScale = .large
    var radiusScale: RadiusScale = .small

    var lightPrimaryAccent = "#123456"
    var lightPrimaryGreen: String?
    var lightPrimaryYellow: String?
    var lightPrimaryRed: String?
    var lightPrimaryBackground: String? = "#101112"
    var lightSecondaryBackground: String? = "#202122"
    var lightTertiaryBackground: String? = "#303132"
    var lightPrimaryFont: String? = "#F1F2F3"
    var lightSecondaryFont: String? = "#D1D2D3"
    var lightTertiaryFont: String? = "#B1B2B3"

    var darkPrimaryAccent = "#ABCDEF"
    var darkPrimaryGreen: String?
    var darkPrimaryYellow: String?
    var darkPrimaryRed: String?
    var darkPrimaryBackground: String? = "#010203"
    var darkSecondaryBackground: String? = "#111213"
    var darkTertiaryBackground: String? = "#212223"
    var darkPrimaryFont: String? = "#E1E2E3"
    var darkSecondaryFont: String? = "#C1C2C3"
    var darkTertiaryFont: String? = "#A1A2A3"
}

private struct PartiallyInvalidTheme: FreakUITheme {
    var spacingScale: SpacingScale = .large
    var radiusScale: RadiusScale = .small

    var lightPrimaryAccent = "invalid"
    var lightPrimaryGreen: String? = "#0F0"
    var lightPrimaryYellow: String?
    var lightPrimaryRed: String?
    var lightPrimaryBackground: String? = "not-a-color"
    var lightSecondaryBackground: String? = "#F4F4F4"

    var darkPrimaryAccent = "#ABCDEF"
    var darkPrimaryGreen: String?
    var darkPrimaryYellow: String?
    var darkPrimaryRed: String?
}

@MainActor
final class ThemeManagerTests: XCTestCase {
    func testOmittedPaletteUsesFreakUIDefaults() {
        ThemeManager.shared.configure(with: MinimalTheme())

        XCTAssertEqual(ThemeManager.shared.lightPrimaryBackground.toHex(), BackgroundColors.primaryLightHex)
        XCTAssertEqual(ThemeManager.shared.lightSecondaryBackground.toHex(), BackgroundColors.secondaryLightHex)
        XCTAssertEqual(ThemeManager.shared.lightTertiaryBackground.toHex(), BackgroundColors.tertiaryLightHex)
        XCTAssertEqual(ThemeManager.shared.lightPrimaryFont.toHex(), FontColors.primaryBlackHex)
        XCTAssertEqual(ThemeManager.shared.lightSecondaryFont.toHex(), FontColors.secondaryBlackHex)
        XCTAssertEqual(ThemeManager.shared.lightTertiaryFont.toHex(), FontColors.tertiaryBlackHex)
    }

    func testCustomPaletteOverridesEverySemanticColor() {
        ThemeManager.shared.configure(with: CustomPaletteTheme())

        XCTAssertEqual(ThemeManager.shared.lightPrimaryBackground.toHex(), "#101112")
        XCTAssertEqual(ThemeManager.shared.lightSecondaryBackground.toHex(), "#202122")
        XCTAssertEqual(ThemeManager.shared.lightTertiaryBackground.toHex(), "#303132")
        XCTAssertEqual(ThemeManager.shared.lightPrimaryFont.toHex(), "#F1F2F3")
        XCTAssertEqual(ThemeManager.shared.lightSecondaryFont.toHex(), "#D1D2D3")
        XCTAssertEqual(ThemeManager.shared.lightTertiaryFont.toHex(), "#B1B2B3")

        XCTAssertEqual(ThemeManager.shared.darkPrimaryBackground.toHex(), "#010203")
        XCTAssertEqual(ThemeManager.shared.darkSecondaryBackground.toHex(), "#111213")
        XCTAssertEqual(ThemeManager.shared.darkTertiaryBackground.toHex(), "#212223")
        XCTAssertEqual(ThemeManager.shared.darkPrimaryFont.toHex(), "#E1E2E3")
        XCTAssertEqual(ThemeManager.shared.darkSecondaryFont.toHex(), "#C1C2C3")
        XCTAssertEqual(ThemeManager.shared.darkTertiaryFont.toHex(), "#A1A2A3")
    }

    func testInvalidColorsFallbackIndividuallyWithoutRejectingTheme() {
        ThemeManager.shared.configure(with: PartiallyInvalidTheme())

        XCTAssertEqual(ThemeManager.shared.lightAccent.toHex(), AccentColors.LightAccent.toHex())
        XCTAssertEqual(ThemeManager.shared.lightGreen.toHex(), "#00FF00")
        XCTAssertEqual(ThemeManager.shared.lightPrimaryBackground.toHex(), BackgroundColors.primaryLightHex)
        XCTAssertEqual(ThemeManager.shared.lightSecondaryBackground.toHex(), "#F4F4F4")

        guard case .large = ThemeManager.shared.spacingScale else {
            return XCTFail("A color error must not reject the theme's spacing scale.")
        }

        guard case .small = ThemeManager.shared.radiusScale else {
            return XCTFail("A color error must not reject the theme's radius scale.")
        }
    }

    func testDefaultForegroundsMeetNormalTextContrastOnEverySurface() {
        let schemes = [
            (
                foregrounds: [
                    FontColors.primaryBlackHex,
                    FontColors.secondaryBlackHex,
                    FontColors.tertiaryBlackHex
                ],
                backgrounds: [
                    BackgroundColors.primaryLightHex,
                    BackgroundColors.secondaryLightHex,
                    BackgroundColors.tertiaryLightHex
                ]
            ),
            (
                foregrounds: [
                    FontColors.primaryWhiteHex,
                    FontColors.secondaryWhiteHex,
                    FontColors.tertiaryWhiteHex
                ],
                backgrounds: [
                    BackgroundColors.primaryDarkHex,
                    BackgroundColors.secondaryDarkHex,
                    BackgroundColors.tertiaryDarkHex
                ]
            )
        ]

        for scheme in schemes {
            for foreground in scheme.foregrounds {
                for background in scheme.backgrounds {
                    XCTAssertGreaterThanOrEqual(
                        FreakColorContrast.ratio(
                            foreground: foreground,
                            background: background
                        ),
                        4.5,
                        "\(foreground) on \(background) must support normal text."
                    )
                }
            }
        }
    }
}
