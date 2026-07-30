//
//  FFontResolver.swift
//  FreakUI
//

import SwiftUI

#if os(iOS)
import UIKit
#elseif os(macOS)
import AppKit
#endif

enum FSystemFontDesign {
    case standard
    case rounded
    case monospaced
}

private enum FFontFamilyRole {
    case text
    case number
}

@MainActor
enum FFontResolver {
    static func textFont(
        pointSize: CGFloat,
        weight: FFontWeight,
        systemDesign: FSystemFontDesign = .standard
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
        weight: FFontWeight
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
        weight: FFontWeight,
        systemDesign: FSystemFontDesign = .standard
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
        systemDesign: FSystemFontDesign = .standard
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

    static func invalidCustomFaceNames(in typography: FTypography) -> [String] {
        let names = customFaces(in: typography)

        return Array(Set(names.filter { !isFaceAvailable($0) })).sorted()
    }

    private static func font(
        role: FFontFamilyRole,
        pointSize: CGFloat,
        weight: FFontWeight,
        systemDesign: FSystemFontDesign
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
        for role: FFontFamilyRole,
        weight: FFontWeight
    ) -> String? {
        switch role {
        case .text:
            guard case let .custom(faces) = FThemeManager.shared.typography.textFamily else {
                return nil
            }
            return faces.face(for: weight)
        case .number:
            guard case let .custom(faces) = FThemeManager.shared.typography.numberFamily else {
                return nil
            }
            return faces.face(for: weight)
        }
    }

    private static func customFaces(in typography: FTypography) -> [String] {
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
        systemDesign: FSystemFontDesign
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
        weight: FFontWeight,
        systemDesign: FSystemFontDesign = .standard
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
        systemDesign: FSystemFontDesign
    ) -> UIFont {
        let font = UIFont.systemFont(ofSize: pointSize, weight: weight)

        guard let descriptor = font.fontDescriptor.withDesign(systemDesign.uiKitDesign) else {
            return font
        }

        return UIFont(descriptor: descriptor, size: pointSize)
    }
    #endif
}

private extension FFontWeight {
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

private extension FSystemFontDesign {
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
