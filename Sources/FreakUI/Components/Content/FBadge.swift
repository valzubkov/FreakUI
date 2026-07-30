//
//  FBadge.swift
//  FreakUI
//

import SwiftUI

/// Selects solid or outlined-filled badge treatment.
public enum FBadgeStyle: CaseIterable, Sendable, Equatable {
    case solid
    case outlinedFilled
}

/// Limits a circular badge to its first one or two formatted characters.
public enum FBadgeCharacterCount: Int, CaseIterable, Sendable, Equatable {
    case one = 1
    case two = 2
}

/// The badge shape and its valid sizing options.
///
/// Circular badges always use size-derived square geometry. Rectangular badges
/// expose independent strict horizontal and vertical sizing modes.
public enum FBadgePresentation: Sendable, Equatable {
    case circle(characters: FBadgeCharacterCount)
    case rectangle(
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        verticalSizingMode: FVerticalSizingMode = .hugContents
    )
}

/// A compact formatted value marker.
public struct FBadge: View {
    private let value: FValueType
    private let presentation: FBadgePresentation
    private let style: FBadgeStyle
    private let size: FComponentSize
    private let color: Color
    private let labelColor: Color?

    /// Creates a circular or rectangular badge from a formatted display value.
    public init(
        _ value: FValueType,
        presentation: FBadgePresentation,
        style: FBadgeStyle = .solid,
        size: FComponentSize = .medium,
        color: Color = .primaryAccent,
        labelColor: Color? = nil
    ) {
        self.value = value
        self.presentation = presentation
        self.style = style
        self.size = size
        self.color = color
        self.labelColor = labelColor
    }

    public var body: some View {
        switch presentation {
        case let .circle(characters):
            label(String(value.formattedValue.prefix(characters.rawValue)))
                .frame(width: size.badgeDiameter, height: size.badgeDiameter)
                .background(background)
                .clipShape(Circle())
                .overlay { Circle().stroke(outline, lineWidth: outlineWidth) }
                .accessibilityLabel(value.formattedValue)
        case let .rectangle(horizontal, vertical):
            label(value.formattedValue)
                .padding(.horizontal, size.horizontalPadding)
                .padding(.vertical, size.verticalPadding / 2)
                .fSizing(horizontal: horizontal, vertical: vertical)
                .background(background)
                .clipShape(RoundedRectangle(cornerRadius: size.cornerRadius))
                .overlay {
                    RoundedRectangle(cornerRadius: size.cornerRadius)
                        .stroke(outline, lineWidth: outlineWidth)
                }
                .accessibilityLabel(value.formattedValue)
        }
    }

    private func label(_ text: String) -> some View {
        Text(text)
            .font(value.isNumeric ? size.numberFont : size.titleFont)
            .foregroundStyle(labelColor ?? defaultLabelColor)
            .lineLimit(1)
            .minimumScaleFactor(0.7)
    }

    private var background: Color {
        style == .solid ? color : color.opacity(0.1)
    }

    private var outline: Color {
        style == .outlinedFilled ? color : .clear
    }

    private var outlineWidth: CGFloat {
        style == .outlinedFilled ? size.outlineWidth : 0
    }

    private var defaultLabelColor: Color {
        style == .solid ? .primaryInvertedFont : color
    }
}

private extension FValueType {
    var isNumeric: Bool {
        switch self {
        case .int, .double, .decimal, .duration: true
        case .string, .date, .time: false
        }
    }
}

@MainActor
private extension FComponentSize {
    var badgeDiameter: CGFloat { controlHeight }

    var outlineWidth: CGFloat {
        switch self {
        case .extraExtraSmall: 0.2
        case .extraSmall: 0.3
        case .small: 0.4
        case .medium: 0.6
        case .large: 0.8
        case .extraLarge: 1
        case .extraExtraLarge: 1.2
        }
    }
}
