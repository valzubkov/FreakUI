//
//  FCategory.swift
//  FreakUI
//

import SwiftUI

/// Resolves a category label from a semantic or client-supplied color.
public enum FCategoryLabelColor: Sendable {
    case primary
    case secondary
    case category
    case custom(Color)
}

/// Displays a category as an ellipse, labeled ellipse, or outlined-filled label.
public enum FCategoryPresentation: Sendable {
    case ellipse
    case labeled(labelColor: FCategoryLabelColor = .primary)
    case outlinedFilled(labelColor: FCategoryLabelColor = .category)
}

/// Displays membership in a client-defined category.
public struct FCategory: View {
    private let label: String
    private let color: Color
    private let presentation: FCategoryPresentation
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode

    /// Creates a category marker using a client-owned label and semantic color.
    public init(
        _ label: String,
        color: Color,
        presentation: FCategoryPresentation = .labeled(),
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents
    ) {
        self.label = label
        self.color = color
        self.presentation = presentation
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
    }

    public var body: some View {
        switch presentation {
        case .ellipse:
            ellipse
                .fHorizontalSizing(horizontalSizingMode, alignment: .leading)
                .accessibilityLabel(label)
        case let .labeled(labelColor):
            HStack(spacing: size.compactGap) {
                ellipse
                Text(label).font(size.captionFont).foregroundStyle(labelColor.color(category: color))
                if usesAvailableWidth { Spacer(minLength: 0) }
            }
            .fHorizontalSizing(horizontalSizingMode, alignment: .leading)
            .accessibilityElement(children: .combine)
        case let .outlinedFilled(labelColor):
            Text(label)
                .font(size.captionFont)
                .foregroundStyle(labelColor.color(category: color))
                .padding(.horizontal, size.horizontalPadding)
                .padding(.vertical, size.verticalPadding / 2)
                .fHorizontalSizing(horizontalSizingMode, alignment: .leading)
                .background(color.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: size.cornerRadius))
                .overlay {
                    RoundedRectangle(cornerRadius: size.cornerRadius).stroke(color, lineWidth: 0.8)
                }
        }
    }

    private var ellipse: some View {
        Circle().fill(color).frame(width: size.categoryDiameter, height: size.categoryDiameter)
    }

    private var usesAvailableWidth: Bool {
        horizontalSizingMode != .hugContents
    }
}

@MainActor
private extension FCategoryLabelColor {
    func color(category: Color) -> Color {
        switch self {
        case .primary: .primaryFont
        case .secondary: .secondaryFont
        case .category: category
        case let .custom(color): color
        }
    }
}

private extension FComponentSize {
    var categoryDiameter: CGFloat {
        switch self {
        case .extraExtraSmall: 6
        case .extraSmall: 8
        case .small: 10
        case .medium: 12
        case .large: 14
        case .extraLarge: 16
        case .extraExtraLarge: 18
        }
    }
}
