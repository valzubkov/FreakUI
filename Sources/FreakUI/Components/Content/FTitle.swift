//
//  FTitle.swift
//  FreakUI
//

import SwiftUI

/// Selects title, subtitle, or label typography hierarchy.
public enum FTitleStyle: CaseIterable, Sendable {
    case title
    case subtitle
    case label
}

/// A semantic interface-hierarchy label with optional action or navigation behavior.
public struct FTitle: View {
    private let label: String
    private let style: FTitleStyle
    private let size: FComponentSize
    private let uppercased: Bool
    private let horizontalSizingMode: FHorizontalSizingMode
    private let contentAlignment: FContentAlignment
    private let interaction: FInteraction
    private let labelColor: Color?
    private let chevronColor: Color

    /// Creates a title, subtitle, or label with optional shared interaction behavior.
    public init(
        _ label: String,
        style: FTitleStyle = .title,
        size: FComponentSize = .medium,
        uppercased: Bool = false,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        contentAlignment: FContentAlignment = .left,
        interaction: FInteraction = .none,
        labelColor: Color? = nil,
        chevronColor: Color = .secondaryFont
    ) {
        self.label = label
        self.style = style
        self.size = size
        self.uppercased = uppercased
        self.horizontalSizingMode = horizontalSizingMode
        self.contentAlignment = contentAlignment
        self.interaction = interaction
        self.labelColor = labelColor
        self.chevronColor = chevronColor
    }

    public var body: some View {
        FInteractiveContent(interaction: interaction) {
            HStack(spacing: size.compactGap) {
                Text(uppercased ? label.uppercased() : label)
                    .font(style.font(size: size))
                    .foregroundStyle(labelColor ?? style.defaultColor)
                    .multilineTextAlignment(contentAlignment.textAlignment)
                if interaction.showsNavigationAffordance {
                    Image(systemName: "chevron.right")
                        .font(size.iconFont)
                        .foregroundStyle(chevronColor)
                        .accessibilityHidden(true)
                }
            }
            .contentShape(Rectangle())
            .fHorizontalSizing(horizontalSizingMode, alignment: contentAlignment.alignment)
        }
    }
}

@MainActor
extension FTitleStyle {
    func font(size: FComponentSize) -> Font {
        switch self {
        case .title: size.titleFont
        case .subtitle: size.bodyFont
        case .label: size.labelFont
        }
    }

    var defaultColor: Color {
        switch self {
        case .title: .primaryFont
        case .subtitle, .label: .secondaryFont
        }
    }
}

private extension FContentAlignment {
    var textAlignment: TextAlignment {
        switch self {
        case .left: .leading
        case .center: .center
        case .right: .trailing
        }
    }
}
