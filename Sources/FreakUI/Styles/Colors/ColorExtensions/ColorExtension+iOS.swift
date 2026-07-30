//
//  ColorExtension+iOS.swift
//  FreakUI
//

#if os(iOS)

import SwiftUI
import UIKit

extension UIColor {
    convenience init(
        light lightColor: @escaping @autoclosure () -> UIColor,
        dark darkColor: @escaping @autoclosure () -> UIColor
    ) {
        self.init { traits in
            switch traits.userInterfaceStyle {
            case .dark: darkColor()
            case .light, .unspecified: lightColor()
            @unknown default: lightColor()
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
            UIColor(
                light: UIColor(lightColor()),
                dark: UIColor(darkColor())
            )
        )
    }

    /// Returns the color's sRGB value as an uppercase `#RRGGBB` string.
    func toHex() -> String {
        let color = UIColor(self)
        guard let components = color.cgColor.components else { return "#000000" }

        let red: CGFloat
        let green: CGFloat
        let blue: CGFloat

        if components.count >= 3 {
            red = components[0]
            green = components[1]
            blue = components[2]
        } else {
            red = components[0]
            green = components[0]
            blue = components[0]
        }

        return String(
            format: "#%02lX%02lX%02lX",
            lroundf(Float(red * 255)),
            lroundf(Float(green * 255)),
            lroundf(Float(blue * 255))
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
        let style: UIUserInterfaceStyle = colorScheme == .dark ? .dark : .light
        let resolved = UIColor(self).resolvedColor(with: UITraitCollection(userInterfaceStyle: style))
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0
        guard resolved.getRed(&red, green: &green, blue: &blue, alpha: &alpha) else { return .white }
        return fContrastForeground(red: red, green: green, blue: blue)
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
