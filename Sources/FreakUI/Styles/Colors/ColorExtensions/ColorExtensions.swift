//
//  ColorExtensions.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 29.09.2024.
//

import Foundation
import SwiftUI

/// Color view that updates based on the current user's color scheme
public struct AdaptiveColor: View, @unchecked Sendable {
    @Environment(\.colorScheme) private var colorScheme
    private let light: @Sendable () -> Color
    private let dark: @Sendable () -> Color
     
    public init(
        light: @Sendable @escaping @autoclosure () -> Color,
        dark: @Sendable @escaping @autoclosure () -> Color
    ) {
        self.light = light
        self.dark = dark
    }
    
    private var color: Color {
        switch colorScheme {
        case .light:
            return light()
        case .dark:
            return dark()
        @unknown default:
            return light()
        }
    }
     
    public var body: some View {
        color
    }
}

/// Conforms to ShapeStyle and resolves "Accessing Environment ColorScheme’s value outside of being installed on a View" warning
extension AdaptiveColor: ShapeStyle {
    nonisolated public func resolve(in environment: EnvironmentValues) -> some ShapeStyle {
        switch environment.colorScheme {
        case .light:
            return light()
        case .dark:
            return dark()
        @unknown default:
            return light()
        }
    }
}
