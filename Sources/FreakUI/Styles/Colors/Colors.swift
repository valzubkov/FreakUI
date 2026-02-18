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
            light: BackgroundColors.PrimaryLightBackground,
            dark: BackgroundColors.PrimaryDarkBackground
        )
    }
    public static var secondaryBackground: Self {
        AdaptiveColor(
            light: BackgroundColors.SecondaryLightBackground,
            dark: BackgroundColors.SecondaryDarkBackground
        )
    }
    public static var tertiaryBackground: Self {
        AdaptiveColor(
            light: BackgroundColors.TertiaryLightBackground,
            dark: BackgroundColors.TertiaryDarkBackground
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
            light: FontColors.PrimaryBlackFont,
            dark: FontColors.PrimaryWhiteFont
        )
    }
    public static var secondaryFont: Self {
        AdaptiveColor(
            light: FontColors.SecondaryBlackFont,
            dark: FontColors.SecondaryWhiteFont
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
            light: BackgroundColors.PrimaryLightBackground,
            dark: BackgroundColors.PrimaryDarkBackground
        )
    }
    public static var secondaryBackground: Self {
        Self (
            light: BackgroundColors.SecondaryLightBackground,
            dark: BackgroundColors.SecondaryDarkBackground
        )
    }
    public static var tertiaryBackground: Self {
        Self (
            light: BackgroundColors.TertiaryLightBackground,
            dark: BackgroundColors.TertiaryDarkBackground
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
            light: FontColors.PrimaryBlackFont,
            dark: FontColors.PrimaryWhiteFont
        )
    }
    public static var secondaryFont: Self {
        Self (
            light: FontColors.SecondaryBlackFont,
            dark: FontColors.SecondaryWhiteFont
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
