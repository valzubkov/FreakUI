//
//  FAdaptiveColor.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 29.09.2024.
//

import SwiftUI

/// A color and shape style that resolves separate Light and Dark Mode values.
public struct FAdaptiveColor: View {
    @Environment(\.colorScheme) private var colorScheme

    private let light: Color
    private let dark: Color

    /// Creates a semantic color from separate Light and Dark Mode values.
    public init(light: Color, dark: Color) {
        self.light = light
        self.dark = dark
    }

    public var body: some View {
        resolved(for: colorScheme)
    }

    private func resolved(for colorScheme: ColorScheme) -> Color {
        switch colorScheme {
        case .light: light
        case .dark: dark
        @unknown default: light
        }
    }
}

extension FAdaptiveColor: ShapeStyle {
    /// Resolves the color using the supplied SwiftUI environment.
    nonisolated public func resolve(in environment: EnvironmentValues) -> some ShapeStyle {
        switch environment.colorScheme {
        case .light: light
        case .dark: dark
        @unknown default: light
        }
    }
}
