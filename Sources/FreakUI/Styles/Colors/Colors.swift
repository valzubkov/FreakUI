//
//  Colors.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 30.11.2024.
//

import SwiftUI

@MainActor
extension ShapeStyle where Self == AdaptiveColor {
    public static var primaryAccent: Self {
        AdaptiveColor(
            light: ThemeManager.shared.lightAccent,
            dark: ThemeManager.shared.darkAccent
        )
    }
    
    public static var primaryBackground: Self {
        AdaptiveColor(
            light: ThemeManager.shared.lightPrimaryBackground,
            dark: ThemeManager.shared.darkPrimaryBackground
        )
    }
    public static var secondaryBackground: Self {
        AdaptiveColor(
            light: ThemeManager.shared.lightSecondaryBackground,
            dark: ThemeManager.shared.darkSecondaryBackground
        )
    }
    public static var tertiaryBackground: Self {
        AdaptiveColor(
            light: ThemeManager.shared.lightTertiaryBackground,
            dark: ThemeManager.shared.darkTertiaryBackground
        )
    }
    
    public static var loadingBackground: Self {
        AdaptiveColor(
            light: BackgroundColors.PrimaryDarkBackground,
            dark: BackgroundColors.PrimaryDarkBackground
        )
    }
    
    public static var negativeBackground: Self {
        AdaptiveColor(
            light: AccentColors.DarkRed,
            dark: AccentColors.DarkRed
        )
    }
    public static var positiveBackground: Self {
        AdaptiveColor(
            light: AccentColors.DarkGreen,
            dark: AccentColors.DarkGreen
        )
    }
    
    public static var primaryFont: Self {
        AdaptiveColor(
            light: ThemeManager.shared.lightPrimaryFont,
            dark: ThemeManager.shared.darkPrimaryFont
        )
    }
    public static var secondaryFont: Self {
        AdaptiveColor(
            light: ThemeManager.shared.lightSecondaryFont,
            dark: ThemeManager.shared.darkSecondaryFont
        )
    }
    public static var tertiaryFont: Self {
        AdaptiveColor(
            light: ThemeManager.shared.lightTertiaryFont,
            dark: ThemeManager.shared.darkTertiaryFont
        )
    }
    public static var primaryInvertedFont: Self {
        AdaptiveColor(
            light: FontColors.PrimaryWhiteFont,
            dark: FontColors.PrimaryBlackFont
        )
    }
    public static var secondaryInvertedFont: Self {
        AdaptiveColor(
            light: FontColors.SecondaryWhiteFont,
            dark: FontColors.SecondaryBlackFont
        )
    }
    public static var primaryStaticFont: Self {
        AdaptiveColor(
            light: FontColors.PrimaryBlackFont,
            dark: FontColors.PrimaryBlackFont
        )
    }
    
    public static var primaryGreen: Self {
        AdaptiveColor(
            light: ThemeManager.shared.lightGreen,
            dark: ThemeManager.shared.darkGreen
        )
    }
    public static var primaryYellow: Self {
        AdaptiveColor(
            light: ThemeManager.shared.lightYellow,
            dark: ThemeManager.shared.darkYellow
        )
    }
    public static var primaryRed: Self {
        AdaptiveColor(
            light: ThemeManager.shared.lightRed,
            dark: ThemeManager.shared.darkRed
        )
    }
}

extension Color {
    public static var primaryAccent: Self {
        Self(
            light: ThemeManager.shared.lightAccent,
            dark: ThemeManager.shared.darkAccent
        )
    }
    
    public static var primaryBackground: Self {
        Self (
            light: ThemeManager.shared.lightPrimaryBackground,
            dark: ThemeManager.shared.darkPrimaryBackground
        )
    }
    public static var secondaryBackground: Self {
        Self (
            light: ThemeManager.shared.lightSecondaryBackground,
            dark: ThemeManager.shared.darkSecondaryBackground
        )
    }
    public static var tertiaryBackground: Self {
        Self (
            light: ThemeManager.shared.lightTertiaryBackground,
            dark: ThemeManager.shared.darkTertiaryBackground
        )
    }
    
    public static var loadingBackground: Self {
        Self (
            light: BackgroundColors.PrimaryDarkBackground,
            dark: BackgroundColors.PrimaryDarkBackground
        )
    }
    
    public static var negativeBackground: Self {
        Self (
            light: AccentColors.DarkRed,
            dark: AccentColors.DarkRed
        )
    }
    public static var positiveBackground: Self {
        Self (
            light: AccentColors.DarkGreen,
            dark: AccentColors.DarkGreen
        )
    }
    
    public static var primaryFont: Self {
        Self (
            light: ThemeManager.shared.lightPrimaryFont,
            dark: ThemeManager.shared.darkPrimaryFont
        )
    }
    public static var secondaryFont: Self {
        Self (
            light: ThemeManager.shared.lightSecondaryFont,
            dark: ThemeManager.shared.darkSecondaryFont
        )
    }
    public static var tertiaryFont: Self {
        Self (
            light: ThemeManager.shared.lightTertiaryFont,
            dark: ThemeManager.shared.darkTertiaryFont
        )
    }
    public static var primaryInvertedFont: Self {
        Self (
            light: FontColors.PrimaryWhiteFont,
            dark: FontColors.PrimaryBlackFont
        )
    }
    public static var secondaryInvertedFont: Self {
        Self (
            light: FontColors.SecondaryWhiteFont,
            dark: FontColors.SecondaryBlackFont
        )
    }
    public static var primaryStaticFont: Self {
        Self (
            light: FontColors.PrimaryBlackFont,
            dark: FontColors.PrimaryBlackFont
        )
    }
    
    public static var primaryGreen: Self {
        Self (
            light: ThemeManager.shared.lightGreen,
            dark: ThemeManager.shared.darkGreen
        )
    }
    public static var primaryYellow: Self {
        Self (
            light: ThemeManager.shared.lightYellow,
            dark: ThemeManager.shared.darkYellow
        )
    }
    public static var primaryRed: Self {
        Self (
            light: ThemeManager.shared.lightRed,
            dark: ThemeManager.shared.darkRed
        )
    }
}
