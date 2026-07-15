//
//  FreakTypography.swift
//  FreakUI
//

import Foundation

public enum FreakFontWeight: String, CaseIterable, Sendable {
    case regular
    case medium
    case semibold
    case bold
}

public struct FreakFontFaces: Sendable, Equatable {
    public let regular: String
    public let medium: String
    public let semibold: String
    public let bold: String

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

    func face(for weight: FreakFontWeight) -> String {
        switch weight {
        case .regular:
            regular
        case .medium:
            medium
        case .semibold:
            semibold
        case .bold:
            bold
        }
    }

    var allFaces: [String] {
        [regular, medium, semibold, bold]
    }
}

public enum FreakTextFontFamily: Sendable, Equatable {
    case system
    case custom(FreakFontFaces)
}

public enum FreakNumberFontFamily: Sendable, Equatable {
    case systemMonospaced
    case custom(FreakFontFaces)
}

public struct FreakTypography: Sendable, Equatable {
    public let textFamily: FreakTextFontFamily
    public let numberFamily: FreakNumberFontFamily

    public init(
        textFamily: FreakTextFontFamily,
        numberFamily: FreakNumberFontFamily
    ) {
        self.textFamily = textFamily
        self.numberFamily = numberFamily
    }

    public static let system = FreakTypography(
        textFamily: .system,
        numberFamily: .systemMonospaced
    )
}
