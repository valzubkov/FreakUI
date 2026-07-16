//
//  FreakFontResolver.swift
//  FreakUI
//

import SwiftUI

#if os(iOS)
import UIKit
#elseif os(macOS)
import AppKit
#endif

enum FreakSystemFontDesign {
    case standard
    case rounded
    case monospaced
}

private enum FreakFontFamilyRole {
    case text
    case number
}

enum FreakFontResolver {
    static func textFont(
        pointSize: CGFloat,
        weight: FreakFontWeight,
        systemDesign: FreakSystemFontDesign = .standard
    ) -> Font {
        font(
            role: .text,
            pointSize: pointSize,
            weight: weight,
            systemDesign: systemDesign
        )
    }

    static func numberFont(
        pointSize: CGFloat,
        weight: FreakFontWeight
    ) -> Font {
        font(
            role: .number,
            pointSize: pointSize,
            weight: weight,
            systemDesign: .monospaced
        )
    }

    static func iconFont(
        pointSize: CGFloat,
        weight: FreakFontWeight,
        systemDesign: FreakSystemFontDesign = .standard
    ) -> Font {
        systemIconFont(
            pointSize: pointSize,
            weight: weight.swiftUIWeight,
            systemDesign: systemDesign
        )
    }

    static func systemIconFont(
        pointSize: CGFloat,
        weight: Font.Weight,
        systemDesign: FreakSystemFontDesign = .standard
    ) -> Font {
        systemFont(
            pointSize: pointSize,
            weight: weight,
            systemDesign: systemDesign
        )
    }

    #if os(iOS)
    static func navigationInlineTitleFont() -> UIFont {
        textUIFont(pointSize: 17, weight: .semibold)
    }

    static func navigationLargeTitleFont() -> UIFont {
        textUIFont(pointSize: 34, weight: .bold)
    }

    static func navigationButtonFont() -> UIFont {
        textUIFont(pointSize: 17, weight: .regular)
    }

    static func tabBarStackedTitleFont() -> UIFont {
        textUIFont(pointSize: 10, weight: .medium)
    }

    static func tabBarInlineTitleFont() -> UIFont {
        textUIFont(pointSize: 13, weight: .medium)
    }
    #endif

    static func invalidCustomFaceNames(in typography: FreakTypography) -> [String] {
        let names = customFaces(in: typography)

        return Array(Set(names.filter { !isFaceAvailable($0) })).sorted()
    }

    private static func font(
        role: FreakFontFamilyRole,
        pointSize: CGFloat,
        weight: FreakFontWeight,
        systemDesign: FreakSystemFontDesign
    ) -> Font {
        if let face = customFace(for: role, weight: weight), isFaceAvailable(face) {
            return Font.custom(face, fixedSize: pointSize)
        }

        return systemFont(
            pointSize: pointSize,
            weight: weight.swiftUIWeight,
            systemDesign: systemDesign
        )
    }

    private static func customFace(
        for role: FreakFontFamilyRole,
        weight: FreakFontWeight
    ) -> String? {
        switch role {
        case .text:
            guard case let .custom(faces) = ThemeManager.shared.typography.textFamily else {
                return nil
            }
            return faces.face(for: weight)
        case .number:
            guard case let .custom(faces) = ThemeManager.shared.typography.numberFamily else {
                return nil
            }
            return faces.face(for: weight)
        }
    }

    private static func customFaces(in typography: FreakTypography) -> [String] {
        var faces: [String] = []

        if case let .custom(textFaces) = typography.textFamily {
            faces += textFaces.allFaces
        }

        if case let .custom(numberFaces) = typography.numberFamily {
            faces += numberFaces.allFaces
        }

        return faces
    }

    private static func systemFont(
        pointSize: CGFloat,
        weight: Font.Weight,
        systemDesign: FreakSystemFontDesign
    ) -> Font {
        Font.system(
            size: pointSize,
            weight: weight,
            design: systemDesign.swiftUIDesign
        )
    }

    private static func isFaceAvailable(_ face: String) -> Bool {
        #if os(iOS)
        UIFont(name: face, size: 12) != nil
        #elseif os(macOS)
        NSFont(name: face, size: 12) != nil
        #else
        false
        #endif
    }

    #if os(iOS)
    private static func textUIFont(
        pointSize: CGFloat,
        weight: FreakFontWeight,
        systemDesign: FreakSystemFontDesign = .standard
    ) -> UIFont {
        if let face = customFace(for: .text, weight: weight),
           let font = UIFont(name: face, size: pointSize) {
            return font
        }

        return systemUIFont(
            pointSize: pointSize,
            weight: weight.uiKitWeight,
            systemDesign: systemDesign
        )
    }

    private static func systemUIFont(
        pointSize: CGFloat,
        weight: UIFont.Weight,
        systemDesign: FreakSystemFontDesign
    ) -> UIFont {
        let font = UIFont.systemFont(ofSize: pointSize, weight: weight)

        guard let descriptor = font.fontDescriptor.withDesign(systemDesign.uiKitDesign) else {
            return font
        }

        return UIFont(descriptor: descriptor, size: pointSize)
    }
    #endif
}

private extension FreakFontWeight {
    var swiftUIWeight: Font.Weight {
        switch self {
        case .regular:
            .regular
        case .medium:
            .medium
        case .semibold:
            .semibold
        case .bold:
            .bold
        }
    }

    #if os(iOS)
    var uiKitWeight: UIFont.Weight {
        switch self {
        case .regular:
            .regular
        case .medium:
            .medium
        case .semibold:
            .semibold
        case .bold:
            .bold
        }
    }
    #endif
}

private extension FreakSystemFontDesign {
    var swiftUIDesign: Font.Design {
        switch self {
        case .standard:
            .default
        case .rounded:
            .rounded
        case .monospaced:
            .monospaced
        }
    }

    #if os(iOS)
    var uiKitDesign: UIFontDescriptor.SystemDesign {
        switch self {
        case .standard:
            .default
        case .rounded:
            .rounded
        case .monospaced:
            .monospaced
        }
    }
    #endif
}
