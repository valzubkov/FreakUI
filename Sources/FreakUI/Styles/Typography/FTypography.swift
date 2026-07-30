//
//  FTypography.swift
//  FreakUI
//

import Foundation

/// A supported FreakUI font weight.
public enum FFontWeight: String, CaseIterable, Sendable {
    case regular
    case medium
    case semibold
    case bold
}

/// The four concrete font faces required by a custom FreakUI font family.
///
/// Register every font with the client application before configuring
/// ``FThemeManager``. FreakUI reports unavailable faces in debug builds and
/// falls back to the corresponding system font recipe.
public struct FFontFaces: Sendable, Equatable {
    /// PostScript name for the regular face.
    public let regular: String
    /// PostScript name for the medium face.
    public let medium: String
    /// PostScript name for the semibold face.
    public let semibold: String
    /// PostScript name for the bold face.
    public let bold: String

    /// Creates a strict four-weight custom font-family declaration.
    public init(
        regular: String,
        medium: String,
        semibold: String,
        bold: String
    ) {
        self.regular = regular
        self.medium = medium
        self.semibold = semibold
        self.bold = bold
    }

    func face(for weight: FFontWeight) -> String {
        switch weight {
        case .regular: regular
        case .medium: medium
        case .semibold: semibold
        case .bold: bold
        }
    }

    var allFaces: [String] {
        [regular, medium, semibold, bold]
    }
}

/// Selects the font family used by FreakUI text typography.
public enum FTextFontFamily: Sendable, Equatable {
    case system
    case custom(FFontFaces)
}

/// Selects the font family used by FreakUI numeric typography.
public enum FNumberFontFamily: Sendable, Equatable {
    /// Uses Apple's monospaced system design.
    case systemMonospaced

    /// Uses four explicitly registered client-owned faces.
    case custom(FFontFaces)
}

/// Configures FreakUI text and number font families independently.
///
/// ```swift
/// let typography = FTypography(
///     textFamily: .custom(
///         FFontFaces(
///             regular: "Satoshi-Regular",
///             medium: "Satoshi-Medium",
///             semibold: "Satoshi-Bold",
///             bold: "Satoshi-Bold"
///         )
///     ),
///     numberFamily: .systemMonospaced
/// )
/// ```
public struct FTypography: Sendable, Equatable {
    /// Family used by text typography tokens.
    public let textFamily: FTextFontFamily
    /// Family used by numeric typography tokens.
    public let numberFamily: FNumberFontFamily

    /// Creates independent text and number typography families.
    public init(
        textFamily: FTextFontFamily,
        numberFamily: FNumberFontFamily
    ) {
        self.textFamily = textFamily
        self.numberFamily = numberFamily
    }

    /// The default FreakUI typography using system text and monospaced numbers.
    public static let system = FTypography(
        textFamily: .system,
        numberFamily: .systemMonospaced
    )
}
