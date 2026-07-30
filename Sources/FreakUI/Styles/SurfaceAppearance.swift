//
//  SurfaceAppearance.swift
//  FreakUI
//

import SwiftUI

/// The fill applied to a FreakUI-owned surface.
public enum FSurfaceFill: Sendable {
    case primary
    case secondary
    case tertiary
    case custom(Color)
}

/// The outline applied to a FreakUI-owned surface.
public struct FSurfaceOutline: Sendable {
    /// The outline color.
    public let color: Color
    /// The outline width in points.
    public let lineWidth: CGFloat

    /// Creates an outline; negative widths are clamped to zero.
    public init(color: Color, lineWidth: CGFloat = 1) {
        assert(lineWidth >= 0, "A surface outline width must be nonnegative.")
        self.color = color
        self.lineWidth = max(0, lineWidth)
    }
}

/// The shadow elevation applied to a FreakUI-owned surface.
public enum FSurfaceElevation: Sendable {
    case low
    case medium
    case high
    case custom(color: Color, radius: CGFloat, x: CGFloat, y: CGFloat)
}

/// A composable FreakUI surface made from independent fill, outline, and elevation values.
///
/// Start with ``filled``, ``outlined``, or ``elevated`` and compose additional
/// treatment without wrapping the component in another container.
///
/// ```swift
/// let appearance = FSurfaceAppearance.filled
///     .withOutline(FSurfaceOutline(color: .primaryAccent))
///     .withElevation(.low)
/// ```
public struct FSurfaceAppearance: Sendable {
    /// The optional surface fill.
    public let fill: FSurfaceFill?
    /// The optional surface outline.
    public let outline: FSurfaceOutline?
    /// The optional surface elevation.
    public let elevation: FSurfaceElevation?

    /// Creates any valid combination of fill, outline, and elevation.
    public init(
        fill: FSurfaceFill? = nil,
        outline: FSurfaceOutline? = nil,
        elevation: FSurfaceElevation? = nil
    ) {
        self.fill = fill
        self.outline = outline
        self.elevation = elevation
    }

    /// A secondary-background fill without outline or elevation.
    public static var filled: Self {
        .init(fill: .secondary)
    }

    @MainActor
    /// A semantic outline without an implicit fill or elevation.
    public static var outlined: Self {
        .init(outline: .init(color: .secondaryFont, lineWidth: 0.5))
    }

    /// A secondary-background fill with medium elevation.
    public static var elevated: Self {
        .init(fill: .secondary, elevation: .medium)
    }

    /// Returns a copy replacing only the fill.
    public func withFill(_ fill: FSurfaceFill?) -> Self {
        .init(fill: fill, outline: outline, elevation: elevation)
    }

    /// Returns a copy replacing only the outline.
    public func withOutline(_ outline: FSurfaceOutline?) -> Self {
        .init(fill: fill, outline: outline, elevation: elevation)
    }

    /// Returns a copy replacing only the elevation.
    public func withElevation(_ elevation: FSurfaceElevation?) -> Self {
        .init(fill: fill, outline: outline, elevation: elevation)
    }
}

extension FSurfaceElevation {
    struct Metrics {
        let color: Color
        let radius: CGFloat
        let x: CGFloat
        let y: CGFloat
    }

    var metrics: Metrics {
        switch self {
        case .low:
            .init(color: .black.opacity(0.08), radius: 4, x: 0, y: 1)
        case .medium:
            .init(color: .black.opacity(0.1), radius: 8, x: 0, y: 2)
        case .high:
            .init(color: .black.opacity(0.14), radius: 14, x: 0, y: 4)
        case let .custom(color, radius, x, y):
            .init(color: color, radius: max(0, radius), x: x, y: y)
        }
    }

    static let maximumBuiltInClearance: CGFloat = 18
}

private struct FSurfaceModifier: ViewModifier {
    let appearance: FSurfaceAppearance
    let cornerRadius: CGFloat

    func body(content: Content) -> some View {
        let elevation = appearance.elevation?.metrics

        content
            .background {
                if let fill = appearance.fill {
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(fill.color)
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .overlay {
                if let outline = appearance.outline {
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(outline.color, lineWidth: outline.lineWidth)
                }
            }
            .shadow(
                color: elevation?.color ?? .clear,
                radius: elevation?.radius ?? 0,
                x: elevation?.x ?? 0,
                y: elevation?.y ?? 0
            )
    }
}

@MainActor
extension FSurfaceFill {
    var color: Color {
        switch self {
        case .primary: .primaryBackground
        case .secondary: .secondaryBackground
        case .tertiary: .tertiaryBackground
        case let .custom(color): color
        }
    }
}

extension View {
    func fSurface(_ appearance: FSurfaceAppearance, cornerRadius: CGFloat) -> some View {
        modifier(FSurfaceModifier(appearance: appearance, cornerRadius: cornerRadius))
    }
}
