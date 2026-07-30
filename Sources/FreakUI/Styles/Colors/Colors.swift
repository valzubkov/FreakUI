//
//  Colors.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 30.11.2024.
//

import SwiftUI

@MainActor
public extension ShapeStyle where Self == FAdaptiveColor {
    /// Theme-resolved accent shape style.
    static var primaryAccent: Self {
        FAdaptiveColor(light: FThemeManager.shared.lightAccent, dark: FThemeManager.shared.darkAccent)
    }

    /// Theme-resolved primary-background shape style.
    static var primaryBackground: Self {
        FAdaptiveColor(
            light: FThemeManager.shared.lightPrimaryBackground,
            dark: FThemeManager.shared.darkPrimaryBackground
        )
    }

    /// Theme-resolved secondary-background shape style.
    static var secondaryBackground: Self {
        FAdaptiveColor(
            light: FThemeManager.shared.lightSecondaryBackground,
            dark: FThemeManager.shared.darkSecondaryBackground
        )
    }

    /// Theme-resolved tertiary-background shape style.
    static var tertiaryBackground: Self {
        FAdaptiveColor(
            light: FThemeManager.shared.lightTertiaryBackground,
            dark: FThemeManager.shared.darkTertiaryBackground
        )
    }

    /// Theme-resolved primary-foreground shape style.
    static var primaryFont: Self {
        FAdaptiveColor(light: FThemeManager.shared.lightPrimaryFont, dark: FThemeManager.shared.darkPrimaryFont)
    }

    /// Theme-resolved secondary-foreground shape style.
    static var secondaryFont: Self {
        FAdaptiveColor(light: FThemeManager.shared.lightSecondaryFont, dark: FThemeManager.shared.darkSecondaryFont)
    }

    /// Theme-resolved tertiary-foreground shape style.
    static var tertiaryFont: Self {
        FAdaptiveColor(light: FThemeManager.shared.lightTertiaryFont, dark: FThemeManager.shared.darkTertiaryFont)
    }

    /// Primary foreground for inverted surfaces.
    static var primaryInvertedFont: Self {
        FAdaptiveColor(light: FontColors.primaryWhiteFont, dark: FontColors.primaryBlackFont)
    }

    /// Secondary foreground for inverted surfaces.
    static var secondaryInvertedFont: Self {
        FAdaptiveColor(light: FontColors.secondaryWhiteFont, dark: FontColors.secondaryBlackFont)
    }

    /// Theme-resolved green semantic shape style.
    static var primaryGreen: Self {
        FAdaptiveColor(light: FThemeManager.shared.lightGreen, dark: FThemeManager.shared.darkGreen)
    }

    /// Theme-resolved yellow semantic shape style.
    static var primaryYellow: Self {
        FAdaptiveColor(light: FThemeManager.shared.lightYellow, dark: FThemeManager.shared.darkYellow)
    }

    /// Theme-resolved red semantic shape style.
    static var primaryRed: Self {
        FAdaptiveColor(light: FThemeManager.shared.lightRed, dark: FThemeManager.shared.darkRed)
    }
}

@MainActor
public extension Color {
    /// Theme-resolved accent color.
    static var primaryAccent: Self {
        Self(light: FThemeManager.shared.lightAccent, dark: FThemeManager.shared.darkAccent)
    }

    /// Theme-resolved primary-background color.
    static var primaryBackground: Self {
        Self(
            light: FThemeManager.shared.lightPrimaryBackground,
            dark: FThemeManager.shared.darkPrimaryBackground
        )
    }

    /// Theme-resolved secondary-background color.
    static var secondaryBackground: Self {
        Self(
            light: FThemeManager.shared.lightSecondaryBackground,
            dark: FThemeManager.shared.darkSecondaryBackground
        )
    }

    /// Theme-resolved tertiary-background color.
    static var tertiaryBackground: Self {
        Self(
            light: FThemeManager.shared.lightTertiaryBackground,
            dark: FThemeManager.shared.darkTertiaryBackground
        )
    }

    /// Theme-resolved primary-foreground color.
    static var primaryFont: Self {
        Self(light: FThemeManager.shared.lightPrimaryFont, dark: FThemeManager.shared.darkPrimaryFont)
    }

    /// Theme-resolved secondary-foreground color.
    static var secondaryFont: Self {
        Self(light: FThemeManager.shared.lightSecondaryFont, dark: FThemeManager.shared.darkSecondaryFont)
    }

    /// Theme-resolved tertiary-foreground color.
    static var tertiaryFont: Self {
        Self(light: FThemeManager.shared.lightTertiaryFont, dark: FThemeManager.shared.darkTertiaryFont)
    }

    /// Primary foreground color for inverted surfaces.
    static var primaryInvertedFont: Self {
        Self(light: FontColors.primaryWhiteFont, dark: FontColors.primaryBlackFont)
    }

    /// Secondary foreground color for inverted surfaces.
    static var secondaryInvertedFont: Self {
        Self(light: FontColors.secondaryWhiteFont, dark: FontColors.secondaryBlackFont)
    }

    /// Theme-resolved green semantic color.
    static var primaryGreen: Self {
        Self(light: FThemeManager.shared.lightGreen, dark: FThemeManager.shared.darkGreen)
    }

    /// Theme-resolved yellow semantic color.
    static var primaryYellow: Self {
        Self(light: FThemeManager.shared.lightYellow, dark: FThemeManager.shared.darkYellow)
    }

    /// Theme-resolved red semantic color.
    static var primaryRed: Self {
        Self(light: FThemeManager.shared.lightRed, dark: FThemeManager.shared.darkRed)
    }
}
