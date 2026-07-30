//
//  FDataCell.swift
//  FreakUI
//

import SwiftUI

/// Arranges a data cell's labels inline or in a vertical stack.
public enum FDataCellLabelArrangement: CaseIterable, Sendable, Equatable {
    case inline
    case stacked
}

/// A value-focused data cell with optional interaction and a composable surface.
public struct FDataCell: View {
    private let value: FValueType
    private let label: FValueType
    private let secondaryLabel: FValueType?
    private let labelArrangement: FDataCellLabelArrangement
    private let contentAlignment: FContentAlignment
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let verticalSizingMode: FVerticalSizingMode
    private let appearance: FSurfaceAppearance?
    private let interaction: FInteraction
    private let valueColor: Color
    private let labelColor: Color
    private let secondaryLabelColor: Color

    /// Creates a value-focused cell with inline or stacked labels.
    public init(
        value: FValueType,
        label: FValueType,
        secondaryLabel: FValueType? = nil,
        labelArrangement: FDataCellLabelArrangement = .stacked,
        contentAlignment: FContentAlignment = .center,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        appearance: FSurfaceAppearance? = nil,
        interaction: FInteraction = .none,
        valueColor: Color = .primaryFont,
        labelColor: Color = .primaryFont,
        secondaryLabelColor: Color = .secondaryFont
    ) {
        self.value = value
        self.label = label
        self.secondaryLabel = secondaryLabel
        self.labelArrangement = labelArrangement
        self.contentAlignment = contentAlignment
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.appearance = appearance
        self.interaction = interaction
        self.valueColor = valueColor
        self.labelColor = labelColor
        self.secondaryLabelColor = secondaryLabelColor
    }

    public var body: some View {
        FInteractiveContent(interaction: interaction) {
            HStack(spacing: size.compactGap) {
                VStack(alignment: contentAlignment.horizontalAlignment, spacing: size.compactGap) {
                    Text(value.formattedValue).font(size.numberFont).foregroundStyle(valueColor)
                    labels
                }
                if interaction.showsNavigationAffordance { FNavigationChevron(size: size) }
            }
            .contentShape(Rectangle())
            .fOptionalSurface(
                appearance,
                size: size,
                horizontalSizingMode: horizontalSizingMode,
                verticalSizingMode: verticalSizingMode,
                alignment: contentAlignment.alignment
            )
        }
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder
    private var labels: some View {
        if labelArrangement == .inline {
            HStack(spacing: size.compactGap) {
                labelText
                secondaryLabelText
            }
        } else {
            VStack(alignment: contentAlignment.horizontalAlignment, spacing: size.compactGap) {
                labelText
                secondaryLabelText
            }
        }
    }

    private var labelText: some View {
        Text(label.formattedValue).font(size.bodyFont).foregroundStyle(labelColor)
    }

    @ViewBuilder
    private var secondaryLabelText: some View {
        if let secondaryLabel {
            Text(secondaryLabel.formattedValue).font(size.captionFont).foregroundStyle(secondaryLabelColor)
        }
    }
}
