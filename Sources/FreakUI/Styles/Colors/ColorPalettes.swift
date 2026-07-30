//
//  ColorPalettes.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 29.09.2024.
//

import SwiftUI

/// A convenient collection of Apple-native colors for client-owned objects.
public enum DefaultColorLibrary {
    /// Named colors suitable for building a color picker.
    public static let colors: [(name: String, color: Color)] = [
        ("Mint", .mint),
        ("Teal", .teal),
        ("Cyan", .cyan),
        ("Green", .green),
        ("Indigo", .indigo),
        ("Purple", .purple),
        ("Pink", .pink),
        ("Red", .red),
        ("Orange", .orange),
        ("Yellow", .yellow)
    ]

    /// Apple's mint color.
    public static let mint = Color.mint
    /// Apple's teal color.
    public static let teal = Color.teal
    /// Apple's cyan color.
    public static let cyan = Color.cyan
    /// Apple's green color.
    public static let green = Color.green
    /// Apple's indigo color.
    public static let indigo = Color.indigo
    /// Apple's purple color.
    public static let purple = Color.purple
    /// Apple's pink color.
    public static let pink = Color.pink
    /// Apple's red color.
    public static let red = Color.red
    /// Apple's orange color.
    public static let orange = Color.orange
    /// Apple's yellow color.
    public static let yellow = Color.yellow
}

enum AccentColors {
    static let darkAccent = Color(red: 31 / 255, green: 174 / 255, blue: 255 / 255)
    static let darkRed = Color(red: 255 / 255, green: 76 / 255, blue: 108 / 255)
    static let darkGreen = Color(red: 8 / 255, green: 240 / 255, blue: 143 / 255)
    static let darkYellow = Color(red: 255 / 255, green: 208 / 255, blue: 38 / 255)

    static let lightAccent = Color(red: 30 / 255, green: 80 / 255, blue: 108 / 255)
    static let lightRed = Color(red: 243 / 255, green: 71 / 255, blue: 102 / 255)
    static let lightGreen = Color(red: 21 / 255, green: 204 / 255, blue: 127 / 255)
    static let lightYellow = Color(red: 255 / 255, green: 181 / 255, blue: 37 / 255)
}

enum BackgroundColors {
    static let primaryLightHex = "#EAEAEA"
    static let primaryDarkHex = "#000000"
    static let secondaryLightHex = "#F5F5F5"
    static let secondaryDarkHex = "#161A1E"
    static let tertiaryLightHex = "#FFFFFF"
    static let tertiaryDarkHex = "#272C32"

    static let primaryLightBackground = Color(hex: primaryLightHex)
    static let primaryDarkBackground = Color(hex: primaryDarkHex)
    static let secondaryLightBackground = Color(hex: secondaryLightHex)
    static let secondaryDarkBackground = Color(hex: secondaryDarkHex)
    static let tertiaryLightBackground = Color(hex: tertiaryLightHex)
    static let tertiaryDarkBackground = Color(hex: tertiaryDarkHex)
}

enum FontColors {
    static let primaryBlackHex = "#161A1E"
    static let secondaryBlackHex = "#54585A"
    static let tertiaryBlackHex = "#666A6C"
    static let primaryWhiteHex = "#F0EEED"
    static let secondaryWhiteHex = "#AAACAF"
    static let tertiaryWhiteHex = "#929598"

    static let primaryBlackFont = Color(hex: primaryBlackHex)
    static let secondaryBlackFont = Color(hex: secondaryBlackHex)
    static let tertiaryBlackFont = Color(hex: tertiaryBlackHex)
    static let primaryWhiteFont = Color(hex: primaryWhiteHex)
    static let secondaryWhiteFont = Color(hex: secondaryWhiteHex)
    static let tertiaryWhiteFont = Color(hex: tertiaryWhiteHex)
}
