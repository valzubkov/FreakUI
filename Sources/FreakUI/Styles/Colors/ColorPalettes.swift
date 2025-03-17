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
/// These colors are applied globally across the project. There is no need to change them.
public struct BackgroundColors {
    private init() {}
    
    public static let PrimaryLightBackground =       Color(red: 234/255, green: 234/255, blue: 234/255)
    public static let PrimaryDarkBackground =        Color(red: 0/255, green: 0/255, blue: 0/255)
    
    public static let SecondaryLightBackground =     Color(red: 245/255, green: 245/255, blue: 245/255)
    public static let SecondaryDarkBackground =      Color(red: 22/255, green: 26/255, blue: 30/255)
    
    public static let TertiaryLightBackground =      Color(red: 255/255, green: 255/255, blue: 255/255)
    public static let TertiaryDarkBackground =       Color(red: 39/255, green: 44/255, blue: 50/255)
    
    public static let SportyBlueBackground =         Color(red: 192/255, green: 209/255, blue: 213/255)
    public static let SportyYellowBackground =       Color(red: 67/255, green: 64/255, blue: 25/255)
}

/// Colors for fonts with two levels if hierarchy.
///
/// These colors are applied globally across the project. There is no need to change them.
public struct FontColors {
    private init() {}
    
    public static let PrimaryBlackFont =             Color(red: 22/255, green: 26/255, blue: 30/255)
    public static let SecondaryBlackFont =           Color(red: 115/255, green: 118/255, blue: 120/255)
    
    public static let PrimaryWhiteFont =             Color(red: 240/255, green: 238/255, blue: 237/255)
    public static let SecondaryWhiteFont =           Color(red: 170/255, green: 172/255, blue: 175/255)
}
