//
//  FTable.swift
//  FreakUI
//

import SwiftUI

/// Aligns table content inline or splits primary and supporting content.
public enum FTableLayout: Sendable {
    case inline(alignment: FContentAlignment)
    case split
}

/// The sort direction communicated by a table header.
public enum FTableSortState: CaseIterable, Sendable {
    case inactive
    case ascending
    case descending
}

/// The filter state communicated by a table header.
public enum FTableFilterState: CaseIterable, Sendable {
    case inactive
    case active
}

/// Selects the single sorting or filtering affordance shown by a table header.
public enum FTableHeaderControl: Sendable {
    case none
    case sorting(FTableSortState)
    case filtering(FTableFilterState)
}

/// A table header with first-class sorting or filtering affordance state.
public struct FTableHeader: View {
    private let label: FValueType
    private let control: FTableHeaderControl
    private let layout: FTableLayout
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let verticalSizingMode: FVerticalSizingMode
    private let appearance: FSurfaceAppearance?
    private let interaction: FInteraction
    private let labelColor: Color
    private let inactiveControlColor: Color
    private let activeControlColor: Color

    /// Creates a table header with at most one sorting or filtering control.
    public init(
        label: FValueType,
        control: FTableHeaderControl = .none,
        layout: FTableLayout = .inline(alignment: .left),
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        appearance: FSurfaceAppearance? = nil,
        interaction: FInteraction = .none,
        labelColor: Color = .primaryFont,
        inactiveControlColor: Color = .secondaryFont,
        activeControlColor: Color = .primaryAccent
    ) {
        self.label = label
        self.control = control
        self.layout = layout
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.appearance = appearance
        self.interaction = interaction
        self.labelColor = labelColor
        self.inactiveControlColor = inactiveControlColor
        self.activeControlColor = activeControlColor
    }

    public var body: some View {
        FTableSurface(
            size: size,
            horizontalSizingMode: horizontalSizingMode,
            verticalSizingMode: verticalSizingMode,
            appearance: appearance,
            interaction: interaction,
            alignment: alignment.alignment
        ) {
            HStack(spacing: size.compactGap) {
                Text(label.formattedValue).font(size.emphasizedBodyFont).foregroundStyle(labelColor)
                if separatesContent { Spacer(minLength: 0) }
                controlView
                if interaction.showsNavigationAffordance { FNavigationChevron(size: size) }
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityValue(control.accessibilityDescription)
    }

    @ViewBuilder
    private var controlView: some View {
        if let icon = control.icon {
            Image(systemName: icon)
                .font(size.iconFont)
                .foregroundStyle(control.isActive ? activeControlColor : inactiveControlColor)
                .accessibilityLabel(control.accessibilityDescription)
        }
    }

    private var isSplit: Bool {
        if case .split = layout { return true }
        return false
    }

    private var separatesContent: Bool {
        isSplit && horizontalSizingMode != .hugContents
    }

    private var alignment: FContentAlignment {
        if case let .inline(alignment) = layout { return alignment }
        return .left
    }
}

/// A table data cell whose layout matches `FTableHeader` metrics.
public struct FTableCell: View {
    private let value: FValueType
    private let label: FValueType?
    private let icon: String?
    private let layout: FTableLayout
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let verticalSizingMode: FVerticalSizingMode
    private let appearance: FSurfaceAppearance?
    private let interaction: FInteraction
    private let valueColor: Color
    private let labelColor: Color
    private let iconColor: Color?

    /// Creates a table data cell using the same layout metrics as `FTableHeader`.
    public init(
        value: FValueType,
        label: FValueType? = nil,
        icon: String? = nil,
        layout: FTableLayout = .inline(alignment: .left),
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        appearance: FSurfaceAppearance? = nil,
        interaction: FInteraction = .none,
        valueColor: Color = .primaryFont,
        labelColor: Color = .secondaryFont,
        iconColor: Color? = nil
    ) {
        self.value = value
        self.label = label
        self.icon = icon
        self.layout = layout
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.appearance = appearance
        self.interaction = interaction
        self.valueColor = valueColor
        self.labelColor = labelColor
        self.iconColor = iconColor
    }

    public var body: some View {
        FTableSurface(
            size: size,
            horizontalSizingMode: horizontalSizingMode,
            verticalSizingMode: verticalSizingMode,
            appearance: appearance,
            interaction: interaction,
            alignment: alignment.alignment
        ) {
            HStack(spacing: size.compactGap) {
                if let icon {
                    Image(systemName: icon)
                        .font(size.iconFont)
                        .foregroundStyle(iconColor ?? valueColor)
                        .accessibilityHidden(true)
                }
                Text(value.formattedValue).font(size.bodyFont).foregroundStyle(valueColor)
                if separatesContent { Spacer(minLength: 0) }
                if let label {
                    Text(label.formattedValue).font(size.captionFont).foregroundStyle(labelColor)
                }
                if interaction.showsNavigationAffordance { FNavigationChevron(size: size) }
            }
        }
        .accessibilityElement(children: .combine)
    }

    private var isSplit: Bool {
        if case .split = layout { return true }
        return false
    }

    private var separatesContent: Bool {
        isSplit && horizontalSizingMode != .hugContents
    }

    private var alignment: FContentAlignment {
        if case let .inline(alignment) = layout { return alignment }
        return .left
    }
}

private struct FTableSurface<Content: View>: View {
    let size: FComponentSize
    let horizontalSizingMode: FHorizontalSizingMode
    let verticalSizingMode: FVerticalSizingMode
    let appearance: FSurfaceAppearance?
    let interaction: FInteraction
    let alignment: Alignment
    let content: Content

    init(
        size: FComponentSize,
        horizontalSizingMode: FHorizontalSizingMode,
        verticalSizingMode: FVerticalSizingMode,
        appearance: FSurfaceAppearance?,
        interaction: FInteraction,
        alignment: Alignment,
        @ViewBuilder content: () -> Content
    ) {
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.appearance = appearance
        self.interaction = interaction
        self.alignment = alignment
        self.content = content()
    }

    var body: some View {
        FInteractiveContent(interaction: interaction) {
            content
                .contentShape(Rectangle())
                .fOptionalSurface(
                    appearance,
                    size: size,
                    horizontalSizingMode: horizontalSizingMode,
                    verticalSizingMode: verticalSizingMode,
                    alignment: alignment
                )
        }
    }
}

private extension FTableHeaderControl {
    var icon: String? {
        switch self {
        case .none: nil
        case .sorting(.inactive): "arrow.up.arrow.down"
        case .sorting(.ascending): "arrow.up"
        case .sorting(.descending): "arrow.down"
        case .filtering: "line.3.horizontal.decrease"
        }
    }

    var isActive: Bool {
        switch self {
        case .sorting(.ascending), .sorting(.descending), .filtering(.active): true
        case .none, .sorting(.inactive), .filtering(.inactive): false
        }
    }

    var accessibilityDescription: String {
        switch self {
        case .none: ""
        case .sorting(.inactive): "Sorting inactive"
        case .sorting(.ascending): "Sorted ascending"
        case .sorting(.descending): "Sorted descending"
        case .filtering(.inactive): "Filtering inactive"
        case .filtering(.active): "Filter active"
        }
    }
}
