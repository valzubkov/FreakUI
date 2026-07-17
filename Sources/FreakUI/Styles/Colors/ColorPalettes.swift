//
//  ColorPalettes.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 29.09.2024.
//

import Foundation
import SwiftUI

/// Color library, based on native Apple colors
///
/// These colors can be chosen by users, when they create new objects that have colors.
public struct DefaultColorLibrary {
    private init() {}
    
    // For picker usage
    public static let colors: [(name: String, color: Color)] = [
        ("Mint",       Color.mint),
        ("Teal",       Color.teal),
        ("Cyan",       Color.cyan),
        ("Green",      Color.green),
        ("Indigo",     Color.indigo),
        ("Purple",     Color.purple),
        ("Pink",       Color.pink),
        ("Red",        Color.red),
        ("Orange",     Color.orange),
        ("Yellow",     Color.yellow),
    ]
    
    // For direct color access
    public static let mint     = Color.mint
    public static let teal     = Color.teal
    public static let cyan     = Color.cyan
    public static let green    = Color.green
    public static let indigo   = Color.indigo
    public static let purple   = Color.purple
    public static let pink     = Color.pink
    public static let red      = Color.red
    public static let orange   = Color.orange
    public static let yellow   = Color.yellow
}

/// Accent, red, green and yellow colors for dark and light schemes
///
/// These colors are applied globally across the project, they define the style. Choosing these colors is a part of the process of branding.
public struct AccentColors {
    private init() {}
    
    public static let DarkAccent =                   Color(red: 31/255, green: 174/255, blue: 255/255)
    public static let DarkRed =                      Color(red: 255/255, green: 76/255, blue: 108/255)
    public static let DarkGreen =                    Color(red: 8/255, green: 240/255, blue: 143/255)
    public static let DarkYellow =                   Color(red: 255/255, green: 208/255, blue: 38/255)
    
    public static let LightAccent =                  Color(red: 30/255, green: 80/255, blue: 108/255)
    public static let LightRed =                     Color(red: 243/255, green: 71/255, blue: 102/255)
    public static let LightGreen =                   Color(red: 21/255, green: 204/255, blue: 127/255)
    public static let LightYellow =                  Color(red: 255/255, green: 181/255, blue: 37/255)
}

/// Colors for three layers of background
///
/// These defaults are applied globally when the active FreakUI theme does not override them.
public struct BackgroundColors {
    private init() {}

    static let primaryLightHex = "#EAEAEA"
    static let primaryDarkHex = "#000000"
    static let secondaryLightHex = "#F5F5F5"
    static let secondaryDarkHex = "#161A1E"
    static let tertiaryLightHex = "#FFFFFF"
    static let tertiaryDarkHex = "#272C32"

    public static let PrimaryLightBackground =       Color(hex: primaryLightHex)
    public static let PrimaryDarkBackground =        Color(hex: primaryDarkHex)
    
    public static let SecondaryLightBackground =     Color(hex: secondaryLightHex)
    public static let SecondaryDarkBackground =      Color(hex: secondaryDarkHex)
    
    public static let TertiaryLightBackground =      Color(hex: tertiaryLightHex)
    public static let TertiaryDarkBackground =       Color(hex: tertiaryDarkHex)
    
    public static let SportyBlueBackground =         Color(red: 192/255, green: 209/255, blue: 213/255)
    public static let SportyYellowBackground =       Color(red: 67/255, green: 64/255, blue: 25/255)
}

/// Default foreground colors with three levels of hierarchy.
///
/// These defaults are applied globally when the active FreakUI theme does not override them.
public struct FontColors {
    private init() {}

    static let primaryBlackHex = "#161A1E"
    static let secondaryBlackHex = "#54585A"
    static let tertiaryBlackHex = "#666A6C"
    static let primaryWhiteHex = "#F0EEED"
    static let secondaryWhiteHex = "#AAACAF"
    static let tertiaryWhiteHex = "#929598"

    public static let PrimaryBlackFont =             Color(hex: primaryBlackHex)
    public static let SecondaryBlackFont =           Color(hex: secondaryBlackHex)
    public static let TertiaryBlackFont =            Color(hex: tertiaryBlackHex)
    
    public static let PrimaryWhiteFont =             Color(hex: primaryWhiteHex)
    public static let SecondaryWhiteFont =           Color(hex: secondaryWhiteHex)
    public static let TertiaryWhiteFont =            Color(hex: tertiaryWhiteHex)
}
