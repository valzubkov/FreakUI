//
//  ColorExtension+MacOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 30.11.2024.
//

import Foundation
import SwiftUI

#if os(macOS)

// MARK: - For Colors
// Work around for modifiers that conform to Color

/// NSColor that updates based on the current user's color scheme
extension NSColor {
    public convenience init(
        light lightModeColor: @escaping @autoclosure () -> NSColor,
        dark darkModeColor: @escaping @autoclosure () -> NSColor
    ) {
        self.init(name: nil) { appearance in
            switch appearance.bestMatch(from: [.aqua, .darkAqua]) {
            case .aqua?:
                return lightModeColor()
            case .darkAqua?:
                return darkModeColor()
            default:
                return lightModeColor()
            }
        }
    }
}

/// Bridging NSColor and Color
extension Color {
    public init(
        light lightModeColor: @escaping @autoclosure () -> Color,
        dark darkModeColor: @escaping @autoclosure () -> Color
    ) {
        self.init(NSColor(
            light: NSColor(lightModeColor()),
            dark: NSColor(darkModeColor())
        ))
    }
}

// MARK: - For HEX Convertion
// Work around for converting Colors to and from HEX

/// Converting Color to HEX
extension Color {
    public func toHex() -> String {
        let components = NSColor(self).cgColor.components ?? [0, 0, 0, 0]
        let r = Float(components[0])
        let g = Float(components[1])
        let b = Float(components[2])
        return String(format: "#%02lX%02lX%02lX", lroundf(r * 255), lroundf(g * 255), lroundf(b * 255))
    }
}

/// Retrieving Color from HEX
extension Color {
    public init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}


// MARK: - For converting to NSColor
// Converting to NSColor

extension Color {
    public func toNSColor() -> NSColor? {
        let nsColor = NSColor(self)
        return nsColor.usingColorSpace(.deviceRGB)
    }
}

#endif
