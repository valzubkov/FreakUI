//
//  FDataRow.swift
//  FreakUI
//

import SwiftUI

/// A predictable label-left, value-right data row.
public struct FDataRow: View {
    private let label: FValueType
    private let value: FValueType
    private let caption: FValueType?
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let verticalSizingMode: FVerticalSizingMode
    private let appearance: FSurfaceAppearance?
    private let interaction: FInteraction
    private let labelColor: Color
    private let valueColor: Color
    private let captionColor: Color

    /// Creates a label-and-value row with optional caption, surface, and interaction.
    public init(
        label: FValueType,
        value: FValueType,
        caption: FValueType? = nil,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        appearance: FSurfaceAppearance? = nil,
        interaction: FInteraction = .none,
        labelColor: Color = .secondaryFont,
        valueColor: Color = .primaryFont,
        captionColor: Color = .secondaryFont
    ) {
        self.label = label
        self.value = value
        self.caption = caption
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.appearance = appearance
        self.interaction = interaction
        self.labelColor = labelColor
        self.valueColor = valueColor
        self.captionColor = captionColor
    }

    public var body: some View {
        FInteractiveContent(interaction: interaction) {
            HStack(spacing: size.horizontalPadding) {
                Text(label.formattedValue).font(size.bodyFont).foregroundStyle(labelColor)
                if separatesSides { Spacer(minLength: 0) }
                HStack(spacing: size.compactGap) {
                    Text(value.formattedValue).font(size.emphasizedBodyFont).foregroundStyle(valueColor)
                    if let caption {
                        Text(caption.formattedValue).font(size.captionFont).foregroundStyle(captionColor)
                    }
                }
                if interaction.showsNavigationAffordance { FNavigationChevron(size: size) }
            }
            .contentShape(Rectangle())
            .fOptionalSurface(
                appearance,
                size: size,
                horizontalSizingMode: horizontalSizingMode,
                verticalSizingMode: verticalSizingMode
            )
        }
        .accessibilityElement(children: .combine)
    }

    private var separatesSides: Bool {
        if case .hugContents = horizontalSizingMode { return false }
        return true
    }
}
