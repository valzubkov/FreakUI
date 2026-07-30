//
//  ColorExtension+macOS.swift
//  FreakUI
//

#if os(macOS)

import AppKit
import SwiftUI

extension NSColor {
    convenience init(
        light lightColor: @escaping @autoclosure () -> NSColor,
        dark darkColor: @escaping @autoclosure () -> NSColor
    ) {
        self.init(name: nil) { appearance in
            switch appearance.bestMatch(from: [.aqua, .darkAqua]) {
            case .darkAqua?: darkColor()
            case .aqua?, nil: lightColor()
            default: lightColor()
            }
        }
    }
}

public extension Color {
    /// Creates a color that resolves separate Light and Dark Mode values.
    init(
        light lightColor: @escaping @autoclosure () -> Color,
        dark darkColor: @escaping @autoclosure () -> Color
    ) {
        self.init(
            NSColor(
                light: NSColor(lightColor()),
                dark: NSColor(darkColor())
            )
        )
    }

    /// Returns the color's sRGB value as an uppercase `#RRGGBB` string.
    func toHex() -> String {
        guard let color = NSColor(self).usingColorSpace(.sRGB) else { return "#000000" }
        return String(
            format: "#%02lX%02lX%02lX",
            lroundf(Float(color.redComponent * 255)),
            lroundf(Float(color.greenComponent * 255)),
            lroundf(Float(color.blueComponent * 255))
        )
    }

    /// Creates an sRGB color from `#RGB`, `#RRGGBB`, or `#AARRGGBB`.
    /// Invalid input resolves to opaque black.
    init(hex: String) {
        let normalized = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var value: UInt64 = 0
        let hexCharacters = CharacterSet(charactersIn: "0123456789ABCDEFabcdef")
        let isValid = [3, 6, 8].contains(normalized.count)
            && normalized.unicodeScalars.allSatisfy(hexCharacters.contains)
            && Scanner(string: normalized).scanHexInt64(&value)

        guard isValid else {
            self.init(.sRGB, red: 0, green: 0, blue: 0, opacity: 1)
            return
        }

        let alpha: UInt64
        let red: UInt64
        let green: UInt64
        let blue: UInt64

        switch normalized.count {
        case 3:
            (alpha, red, green, blue) = (
                255,
                (value >> 8) * 17,
                ((value >> 4) & 0xF) * 17,
                (value & 0xF) * 17
            )
        case 6:
            (alpha, red, green, blue) = (255, value >> 16, (value >> 8) & 0xFF, value & 0xFF)
        case 8:
            (alpha, red, green, blue) = (value >> 24, (value >> 16) & 0xFF, (value >> 8) & 0xFF, value & 0xFF)
        default:
            preconditionFailure("Validated hexadecimal colors have 3, 6, or 8 digits.")
        }

        self.init(
            .sRGB,
            red: Double(red) / 255,
            green: Double(green) / 255,
            blue: Double(blue) / 255,
            opacity: Double(alpha) / 255
        )
    }
}

extension Color {
    func fReadableForeground(in colorScheme: ColorScheme) -> Color {
        let appearanceName: NSAppearance.Name = colorScheme == .dark ? .darkAqua : .aqua
        guard let appearance = NSAppearance(named: appearanceName) else { return .white }
        var resolved: NSColor?
        appearance.performAsCurrentDrawingAppearance {
            resolved = NSColor(self).usingColorSpace(.sRGB)
        }
        guard let color = resolved else { return .white }
        return fContrastForeground(
            red: color.redComponent,
            green: color.greenComponent,
            blue: color.blueComponent
        )
    }
}

private func fContrastForeground(red: CGFloat, green: CGFloat, blue: CGFloat) -> Color {
    func linear(_ component: CGFloat) -> CGFloat {
        component <= 0.04045 ? component / 12.92 : pow((component + 0.055) / 1.055, 2.4)
    }
    let luminance = 0.2126 * linear(red) + 0.7152 * linear(green) + 0.0722 * linear(blue)
    let whiteContrast = 1.05 / (luminance + 0.05)
    let blackContrast = (luminance + 0.05) / 0.05
    return blackContrast >= whiteContrast ? .black : .white
}

#endif
