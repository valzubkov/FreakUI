//
//  FDashboardCell.swift
//  FreakUI
//

import SwiftUI

/// Aligns dashboard content or separates its primary and secondary values.
public enum FDashboardCellLayout: CaseIterable, Sendable, Equatable {
    case left
    case center
    case right
    case oppositeCorners
}

/// Displays a dashboard result as plain text or a badge.
public enum FDashboardCellCaption: Sendable {
    case plain(FValueType, color: Color? = nil)
    case badge(FValueType, style: FBadgeStyle, color: Color? = nil)
}

/// A dashboard cell with an external header and a prominent inner value area.
public struct FDashboardCell: View {
    private let label: FValueType
    private let value: FValueType
    private let valueCaption: FValueType?
    private let bottomCaption: FDashboardCellCaption?
    private let layout: FDashboardCellLayout
    private let labelUppercased: Bool
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let verticalSizingMode: FVerticalSizingMode
    private let appearance: FSurfaceAppearance
    private let interaction: FInteraction
    private let labelColor: Color
    private let valueColor: Color
    private let valueCaptionColor: Color

    /// Creates a dashboard cell with an external header and surfaced value content.
    public init(
        label: FValueType,
        value: FValueType,
        valueCaption: FValueType? = nil,
        bottomCaption: FDashboardCellCaption? = nil,
        layout: FDashboardCellLayout = .left,
        labelUppercased: Bool = true,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        appearance: FSurfaceAppearance = .filled,
        interaction: FInteraction = .none,
        labelColor: Color = .secondaryFont,
        valueColor: Color = .primaryFont,
        valueCaptionColor: Color = .secondaryFont
    ) {
        self.label = label
        self.value = value
        self.valueCaption = valueCaption
        self.bottomCaption = bottomCaption
        self.layout = layout
        self.labelUppercased = labelUppercased
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.appearance = appearance
        self.interaction = interaction
        self.labelColor = labelColor
        self.valueColor = valueColor
        self.valueCaptionColor = valueCaptionColor
    }

    public var body: some View {
        FInteractiveContent(interaction: interaction) {
            VStack(alignment: alignment.horizontalAlignment, spacing: size.compactGap) {
                HStack(spacing: size.compactGap) {
                    Text(headerText).font(size.labelFont).foregroundStyle(labelColor)
                    if interaction.showsNavigationAffordance { FNavigationChevron(size: size) }
                }
                .frame(
                    maxWidth: usesAvailableWidth ? .infinity : nil,
                    alignment: alignment.alignment
                )

                innerContent
                    .padding(.horizontal, size.horizontalPadding)
                    .padding(.vertical, size.verticalPadding)
                    .frame(
                        maxWidth: usesAvailableWidth ? .infinity : nil,
                        maxHeight: usesAvailableHeight ? .infinity : nil,
                        alignment: innerAlignment
                    )
                    .fSurface(appearance, cornerRadius: size.cornerRadius)
            }
            .contentShape(Rectangle())
            .fSizing(
                horizontal: horizontalSizingMode,
                vertical: verticalSizingMode,
                alignment: alignment.alignment
            )
        }
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder
    private var innerContent: some View {
        if layout == .oppositeCorners {
            VStack(alignment: .leading, spacing: size.verticalPadding) {
                valueContent
                if usesAvailableWidth {
                    HStack {
                        Spacer(minLength: 0)
                        bottomCaptionView
                    }
                } else {
                    bottomCaptionView
                }
            }
        } else {
            VStack(alignment: alignment.horizontalAlignment, spacing: size.compactGap) {
                valueContent
                bottomCaptionView
            }
        }
    }

    private var valueContent: some View {
        HStack(alignment: .firstTextBaseline, spacing: size.compactGap) {
            Text(value.formattedValue).font(size.numberFont).foregroundStyle(valueColor)
            if let valueCaption {
                Text(valueCaption.formattedValue).font(size.captionFont).foregroundStyle(valueCaptionColor)
            }
        }
    }

    @ViewBuilder
    private var bottomCaptionView: some View {
        switch bottomCaption {
        case let .plain(caption, color):
            Text(caption.formattedValue).font(size.captionFont).foregroundStyle(color ?? .secondaryFont)
        case let .badge(caption, style, color):
            FBadge(
                caption,
                presentation: .rectangle(),
                style: style,
                size: size.smaller,
                color: color ?? valueColor
            )
        case nil:
            EmptyView()
        }
    }

    private var headerText: String {
        labelUppercased ? label.formattedValue.uppercased() : label.formattedValue
    }

    private var alignment: FContentAlignment {
        switch layout {
        case .left, .oppositeCorners: .left
        case .center: .center
        case .right: .right
        }
    }

    private var innerAlignment: Alignment {
        layout == .oppositeCorners ? .topLeading : alignment.alignment
    }

    private var usesAvailableWidth: Bool {
        horizontalSizingMode != .hugContents
    }

    private var usesAvailableHeight: Bool {
        verticalSizingMode != .hugContents
    }
}
