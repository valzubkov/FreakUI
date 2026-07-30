import SwiftUI
import XCTest
@testable import FreakUI

private struct MinimalTheme: FTheme {
    let spacingScale: FSpacingScale = .medium
    let radiusScale: FRadiusScale = .medium
    let lightPrimaryAccent = "#123456"
    let darkPrimaryAccent = "#ABCDEF"
}

private struct CustomPaletteTheme: FTheme {
    let spacingScale: FSpacingScale = .large
    let radiusScale: FRadiusScale = .small
    let lightPrimaryAccent = "#123456"
    let lightPrimaryBackground: String? = "#101112"
    let lightSecondaryBackground: String? = "#202122"
    let lightTertiaryBackground: String? = "#303132"
    let lightPrimaryFont: String? = "#F1F2F3"
    let lightSecondaryFont: String? = "#D1D2D3"
    let lightTertiaryFont: String? = "#B1B2B3"
    let darkPrimaryAccent = "#ABCDEF"
    let darkPrimaryBackground: String? = "#010203"
    let darkSecondaryBackground: String? = "#111213"
    let darkTertiaryBackground: String? = "#212223"
    let darkPrimaryFont: String? = "#E1E2E3"
    let darkSecondaryFont: String? = "#C1C2C3"
    let darkTertiaryFont: String? = "#A1A2A3"
}

private struct PartiallyInvalidTheme: FTheme {
    let spacingScale: FSpacingScale = .large
    let radiusScale: FRadiusScale = .small
    let lightPrimaryAccent = "invalid"
    let lightPrimaryGreen: String? = "#0F0"
    let lightPrimaryBackground: String? = "not-a-color"
    let lightSecondaryBackground: String? = "#F4F4F4"
    let darkPrimaryAccent = "#ABCDEF"
}

@MainActor
final class ThemeManagerTests: XCTestCase {
    func testOmittedPaletteUsesFreakUIDefaults() {
        FThemeManager.shared.configure(with: MinimalTheme())
        XCTAssertEqual(FThemeManager.shared.lightPrimaryBackground.toHex(), BackgroundColors.primaryLightHex)
        XCTAssertEqual(FThemeManager.shared.lightSecondaryBackground.toHex(), BackgroundColors.secondaryLightHex)
        XCTAssertEqual(FThemeManager.shared.lightTertiaryBackground.toHex(), BackgroundColors.tertiaryLightHex)
        XCTAssertEqual(FThemeManager.shared.lightPrimaryFont.toHex(), FontColors.primaryBlackHex)
    }

    func testCustomPaletteOverridesSemanticColors() {
        FThemeManager.shared.configure(with: CustomPaletteTheme())
        XCTAssertEqual(FThemeManager.shared.lightPrimaryBackground.toHex(), "#101112")
        XCTAssertEqual(FThemeManager.shared.lightSecondaryBackground.toHex(), "#202122")
        XCTAssertEqual(FThemeManager.shared.lightTertiaryBackground.toHex(), "#303132")
        XCTAssertEqual(FThemeManager.shared.darkPrimaryBackground.toHex(), "#010203")
        XCTAssertEqual(FThemeManager.shared.darkSecondaryFont.toHex(), "#C1C2C3")
    }

    func testInvalidColorsFallbackIndividuallyWithoutRejectingTheme() {
        FThemeManager.shared.configure(with: PartiallyInvalidTheme())
        XCTAssertEqual(FThemeManager.shared.lightAccent.toHex(), AccentColors.lightAccent.toHex())
        XCTAssertEqual(FThemeManager.shared.lightGreen.toHex(), "#00FF00")
        XCTAssertEqual(FThemeManager.shared.lightPrimaryBackground.toHex(), BackgroundColors.primaryLightHex)
        XCTAssertEqual(FThemeManager.shared.lightSecondaryBackground.toHex(), "#F4F4F4")
        XCTAssertEqual(FThemeManager.shared.spacingScale, .large)
        XCTAssertEqual(FThemeManager.shared.radiusScale, .small)
    }

    func testUnavailableCustomFacesAreReportedForFallback() {
        let faces = FFontFaces(
            regular: "FreakUI-Missing-Regular",
            medium: "FreakUI-Missing-Medium",
            semibold: "FreakUI-Missing-Semibold",
            bold: "FreakUI-Missing-Bold"
        )
        let typography = FTypography(textFamily: .custom(faces), numberFamily: .custom(faces))
        XCTAssertEqual(FFontResolver.invalidCustomFaceNames(in: typography).count, 4)
    }
}
