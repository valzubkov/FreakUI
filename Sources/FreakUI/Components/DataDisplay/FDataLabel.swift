//
//  FDataLabel.swift
//  FreakUI
//

import SwiftUI

/// Places the prominent value before or after its label.
public enum FDataValuePosition: CaseIterable, Sendable, Equatable {
    case left
    case right
}

/// Places an icon immediately before or after the prominent value.
public enum FDataIconPosition: CaseIterable, Sendable, Equatable {
    case left
    case right
}

/// Displays a data-label caption as plain content or a badge.
public enum FDataLabelCaption: Sendable {
    case plain(FValueType, color: Color? = nil)
    case badge(FValueType, style: FBadgeStyle, color: Color? = nil)
}

/// A prominent value with independently optional label, icon, and caption.
public struct FDataLabel: View {
    private let value: FValueType
    private let label: FValueType?
    private let icon: String?
    private let caption: FDataLabelCaption?
    private let valuePosition: FDataValuePosition
    private let iconPosition: FDataIconPosition
    private let contentAlignment: FContentAlignment
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let verticalSizingMode: FVerticalSizingMode
    private let appearance: FSurfaceAppearance?
    private let valueColor: Color
    private let labelColor: Color
    private let iconColor: Color?

    /// Creates a compact value composition with optional label, icon, caption, and surface.
    public init(
        value: FValueType,
        label: FValueType? = nil,
        icon: String? = nil,
        caption: FDataLabelCaption? = nil,
        valuePosition: FDataValuePosition = .left,
        iconPosition: FDataIconPosition = .left,
        contentAlignment: FContentAlignment = .left,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        appearance: FSurfaceAppearance? = nil,
        valueColor: Color = .primaryFont,
        labelColor: Color = .secondaryFont,
        iconColor: Color? = nil
    ) {
        self.value = value
        self.label = label
        self.icon = icon
        self.caption = caption
        self.valuePosition = valuePosition
        self.iconPosition = iconPosition
        self.contentAlignment = contentAlignment
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.appearance = appearance
        self.valueColor = valueColor
        self.labelColor = labelColor
        self.iconColor = iconColor
    }

    public var body: some View {
        HStack(spacing: size.compactGap) {
            if valuePosition == .right { labelView }
            valueView
            if valuePosition == .left { labelView }
            captionView
        }
        .fOptionalSurface(
            appearance,
            size: size,
            horizontalSizingMode: horizontalSizingMode,
            verticalSizingMode: verticalSizingMode,
            alignment: contentAlignment.alignment
        )
        .accessibilityElement(children: .combine)
    }

    private var valueView: some View {
        HStack(spacing: size.compactGap) {
            if let icon, iconPosition == .left { iconView(icon) }
            Text(value.formattedValue).font(size.numberFont).foregroundStyle(valueColor)
            if let icon, iconPosition == .right { iconView(icon) }
        }
    }

    @ViewBuilder
    private var labelView: some View {
        if let label {
            Text(label.formattedValue).font(size.bodyFont).foregroundStyle(labelColor)
        }
    }

    private func iconView(_ icon: String) -> some View {
        Image(systemName: icon)
            .font(size.iconFont)
            .foregroundStyle(iconColor ?? valueColor)
            .accessibilityHidden(true)
    }

    @ViewBuilder
    private var captionView: some View {
        switch caption {
        case let .plain(caption, color):
            Text(caption.formattedValue)
                .font(size.captionFont)
                .foregroundStyle(color ?? valueColor)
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
}
