//
//  FreakColorContrast.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 29.09.2024.
//

import Foundation

enum FreakColorContrast {
    static func ratio(foreground: String, background: String) -> Double {
        let foregroundLuminance = relativeLuminance(of: foreground)
        let backgroundLuminance = relativeLuminance(of: background)
        let lighter = max(foregroundLuminance, backgroundLuminance)
        let darker = min(foregroundLuminance, backgroundLuminance)

        return (lighter + 0.05) / (darker + 0.05)
    }

    private static func relativeLuminance(of hex: String) -> Double {
        let normalized = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))
        let expanded: String

        if normalized.count == 3 {
            expanded = normalized.map { "\($0)\($0)" }.joined()
        } else {
            expanded = normalized
        }

        guard let value = UInt64(expanded, radix: 16) else { return 0 }

        let red = Double((value >> 16) & 0xFF) / 255
        let green = Double((value >> 8) & 0xFF) / 255
        let blue = Double(value & 0xFF) / 255

        let linearRed = linearized(red)
        let linearGreen = linearized(green)
        let linearBlue = linearized(blue)

        return 0.2126 * linearRed
            + 0.7152 * linearGreen
            + 0.0722 * linearBlue
    }

    private static func linearized(_ component: Double) -> Double {
        if component <= 0.04045 {
            return component / 12.92
        }

        return pow((component + 0.055) / 1.055, 2.4)
    }
}
