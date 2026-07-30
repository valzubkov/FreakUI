//
//  FSlider.swift
//  FreakUI
//

import SwiftUI

/// Places slider metadata to the left or right of the native control.
public enum FSliderPosition: CaseIterable, Sendable, Equatable {
    case left
    case right
}

/// Hides the displayed value or renders it plainly or in a badge.
public enum FSliderValuePresentation: Sendable, Equatable {
    case hidden
    case plain
    case badge(FBadgeStyle)
}

/// Hides range endpoints or shows both using one number format.
public enum FSliderRangeLabels: Sendable {
    case hidden
    case visible(format: FNumberFormat)
}

/// A native continuous or stepped slider with FreakUI value presentation.
public struct FSlider: View {
    @Binding private var value: Double

    private let range: ClosedRange<Double>
    private let step: Double?
    private let visibleLabel: String?
    private let accessibilityLabel: String
    private let labelPosition: FSliderPosition
    private let uppercasesLabel: Bool
    private let labelColor: Color
    private let valuePosition: FSliderPosition
    private let valuePresentation: FSliderValuePresentation
    private let valueFormat: FNumberFormat
    private let caption: FValueType?
    private let rangeLabels: FSliderRangeLabels
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let color: Color

    /// Creates a continuous slider with a visible label.
    public init(
        value: Binding<Double>,
        in range: ClosedRange<Double>,
        label: String,
        labelPosition: FSliderPosition = .left,
        uppercasesLabel: Bool = false,
        labelColor: Color = .primaryFont,
        valuePosition: FSliderPosition = .right,
        valuePresentation: FSliderValuePresentation = .plain,
        valueFormat: FNumberFormat = .oneDecimal,
        caption: FValueType? = nil,
        rangeLabels: FSliderRangeLabels = .hidden,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        color: Color = .primaryAccent
    ) {
        self.init(
            value: value,
            range: range,
            step: nil,
            visibleLabel: label,
            accessibilityLabel: label,
            labelPosition: labelPosition,
            uppercasesLabel: uppercasesLabel,
            labelColor: labelColor,
            valuePosition: valuePosition,
            valuePresentation: valuePresentation,
            valueFormat: valueFormat,
            caption: caption,
            rangeLabels: rangeLabels,
            size: size,
            horizontalSizingMode: horizontalSizingMode,
            color: color
        )
    }

    /// Creates a stepped slider with a visible label.
    public init(
        value: Binding<Double>,
        in range: ClosedRange<Double>,
        step: Double,
        label: String,
        labelPosition: FSliderPosition = .left,
        uppercasesLabel: Bool = false,
        labelColor: Color = .primaryFont,
        valuePosition: FSliderPosition = .right,
        valuePresentation: FSliderValuePresentation = .plain,
        valueFormat: FNumberFormat = .oneDecimal,
        caption: FValueType? = nil,
        rangeLabels: FSliderRangeLabels = .hidden,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        color: Color = .primaryAccent
    ) {
        assert(step > 0, "FSlider step must be positive.")
        self.init(
            value: value,
            range: range,
            step: max(step, .leastNonzeroMagnitude),
            visibleLabel: label,
            accessibilityLabel: label,
            labelPosition: labelPosition,
            uppercasesLabel: uppercasesLabel,
            labelColor: labelColor,
            valuePosition: valuePosition,
            valuePresentation: valuePresentation,
            valueFormat: valueFormat,
            caption: caption,
            rangeLabels: rangeLabels,
            size: size,
            horizontalSizingMode: horizontalSizingMode,
            color: color
        )
    }

    /// Creates a continuous slider with an accessibility-only label.
    public init(
        value: Binding<Double>,
        in range: ClosedRange<Double>,
        accessibilityLabel: String,
        displayedValuePosition: FSliderPosition = .right,
        valuePresentation: FSliderValuePresentation = .plain,
        valueFormat: FNumberFormat = .oneDecimal,
        caption: FValueType? = nil,
        rangeLabels: FSliderRangeLabels = .hidden,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        color: Color = .primaryAccent
    ) {
        self.init(
            value: value,
            range: range,
            step: nil,
            visibleLabel: nil,
            accessibilityLabel: accessibilityLabel,
            labelPosition: .left,
            uppercasesLabel: false,
            labelColor: .primaryFont,
            valuePosition: displayedValuePosition,
            valuePresentation: valuePresentation,
            valueFormat: valueFormat,
            caption: caption,
            rangeLabels: rangeLabels,
            size: size,
            horizontalSizingMode: horizontalSizingMode,
            color: color
        )
    }

    /// Creates a stepped slider with an accessibility-only label.
    public init(
        value: Binding<Double>,
        in range: ClosedRange<Double>,
        step: Double,
        accessibilityLabel: String,
        displayedValuePosition: FSliderPosition = .right,
        valuePresentation: FSliderValuePresentation = .plain,
        valueFormat: FNumberFormat = .oneDecimal,
        caption: FValueType? = nil,
        rangeLabels: FSliderRangeLabels = .hidden,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        color: Color = .primaryAccent
    ) {
        assert(step > 0, "FSlider step must be positive.")
        self.init(
            value: value,
            range: range,
            step: max(step, .leastNonzeroMagnitude),
            visibleLabel: nil,
            accessibilityLabel: accessibilityLabel,
            labelPosition: .left,
            uppercasesLabel: false,
            labelColor: .primaryFont,
            valuePosition: displayedValuePosition,
            valuePresentation: valuePresentation,
            valueFormat: valueFormat,
            caption: caption,
            rangeLabels: rangeLabels,
            size: size,
            horizontalSizingMode: horizontalSizingMode,
            color: color
        )
    }

    private init(
        value: Binding<Double>,
        range: ClosedRange<Double>,
        step: Double?,
        visibleLabel: String?,
        accessibilityLabel: String,
        labelPosition: FSliderPosition,
        uppercasesLabel: Bool,
        labelColor: Color,
        valuePosition: FSliderPosition,
        valuePresentation: FSliderValuePresentation,
        valueFormat: FNumberFormat,
        caption: FValueType?,
        rangeLabels: FSliderRangeLabels,
        size: FComponentSize,
        horizontalSizingMode: FHorizontalSizingMode,
        color: Color
    ) {
        self._value = value
        self.range = range
        self.step = step
        self.visibleLabel = visibleLabel
        self.accessibilityLabel = accessibilityLabel
        self.labelPosition = labelPosition
        self.uppercasesLabel = uppercasesLabel
        self.labelColor = labelColor
        self.valuePosition = valuePosition
        self.valuePresentation = valuePresentation
        self.valueFormat = valueFormat
        self.caption = caption
        self.rangeLabels = rangeLabels
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.color = color
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: size.compactGap) {
            HStack(spacing: size.horizontalPadding) {
                if let visibleLabel, labelPosition == .left { labelView(visibleLabel) }
                if valuePosition == .left { displayedValue }
                slider
                if valuePosition == .right { displayedValue }
                if let visibleLabel, labelPosition == .right { labelView(visibleLabel) }
            }

            if case let .visible(format) = rangeLabels {
                HStack {
                    Text(format.string(from: range.lowerBound))
                    Spacer(minLength: 0)
                    Text(format.string(from: range.upperBound))
                }
                .font(size.captionFont)
                .foregroundStyle(.secondaryFont)
            }
        }
        .fHorizontalSizing(horizontalSizingMode)
        .accessibilityElement(children: .contain)
    }

    @ViewBuilder
    private var slider: some View {
        if let step {
            Slider(value: $value, in: range, step: step)
                .controlSize(size.controlSize)
                .tint(color)
                .accessibilityLabel(accessibilityLabel)
                .accessibilityValue(valueFormat.string(from: value))
        } else {
            Slider(value: $value, in: range)
                .controlSize(size.controlSize)
                .tint(color)
                .accessibilityLabel(accessibilityLabel)
                .accessibilityValue(valueFormat.string(from: value))
        }
    }

    private func labelView(_ label: String) -> some View {
        Text(uppercasesLabel ? label.uppercased() : label)
            .font(size.labelFont)
            .foregroundStyle(labelColor)
    }

    @ViewBuilder
    private var displayedValue: some View {
        switch valuePresentation {
        case .hidden:
            EmptyView()
        case .plain:
            HStack(spacing: size.compactGap) {
                Text(valueFormat.string(from: value)).font(size.numberFont).foregroundStyle(.primaryFont)
                captionView
            }
        case let .badge(style):
            HStack(spacing: size.compactGap) {
                FBadge(
                    .double(value, format: valueFormat),
                    presentation: .rectangle(),
                    style: style,
                    size: size,
                    color: color
                )
                captionView
            }
        }
    }

    @ViewBuilder
    private var captionView: some View {
        if let caption {
            Text(caption.formattedValue)
                .font(size.captionFont)
                .foregroundStyle(.secondaryFont)
        }
    }
}

private extension FComponentSize {
    var controlSize: ControlSize {
        switch self {
        case .extraExtraSmall, .extraSmall: .mini
        case .small: .small
        case .medium, .large: .regular
        case .extraLarge, .extraExtraLarge: .large
        }
    }
}
