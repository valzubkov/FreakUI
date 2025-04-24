//
//  FSlider.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 24.04.2025.
//

import SwiftUI

public enum FSliderSize {
    case large
    case medium
    case small
}

extension FSliderSize: CaseIterable {
    public static var allCases: [FSliderSize] = [
        .large,
        .medium,
        .small
    ]
    
    public var displayName: String {
        switch self {
        case .large:
            return "Large"
        case .medium:
            return "Medium"
        case .small:
            return "Small"
        }
    }
}

public enum FSliderSizingMode {
    case fillContainer
    case fixedWidth
}

extension FSliderSizingMode: CaseIterable {
    public static var allCases: [FSliderSizingMode] = [
        .fillContainer,
        .fixedWidth
    ]
    
    public var displayName: String {
        switch self {
        case .fillContainer:
            return "Fill"
        case .fixedWidth:
            return "Fixed"
        }
    }
}

public enum FSliderAlignment {
    case left
    case right
}

extension FSliderAlignment: CaseIterable {
    public static var allCases: [FSliderAlignment] = [
        .left,
        .right
    ]
    
    public var displayName: String {
        switch self {
        case .left:
            return "Left"
        case .right:
            return "Right"
        }
    }
}

public enum FSliderValueStyle {
    case plain
    case badge
}

extension FSliderValueStyle: CaseIterable {
    public static var allCases: [FSliderValueStyle] = [
        .plain,
        .badge
    ]
    
    public var displayName: String {
        switch self {
        case .plain:
            return "Plain"
        case .badge:
            return "Badge"
        }
    }
}

/// Slider with label and badge, with 2 types and 24 appearances
///
/// ``FSliderSize``:
/// - large, medium, small
///
/// ``FSliderSizingMode``:
/// - fixedWidth, fillContainer
///
/// ``FSliderAlignment``:
/// - left, right
///
/// ``FSliderValueStyle``:
/// - plain, badge
///
/// > Note:
/// ``label`` is optional. You can choose to initialise ``FSlider`` with ``label`` and ``displayedValue`` or only with ``displayedValue``
///
/// > Tip:
/// If you choose ``.plain`` style of ``FSliderValueStyle``, then set ``badgeStyle`` to ``.plain``.
///
/// ```swift
/// FSlider(
///    value: $sliderValue,
///    range: 0...1,
///    step: 0.01,
///    size: .medium,
///    sizingMode: .fillContainer,
///    alignment: .left,
///    displayedValue: .twoDigitsDouble(sliderValue),
///    displayedValueStyle: .badge,
///    shortenDisplayedValue: true,
///    displayedValueColor: .primaryAccent,
///    badgeStyle: .outlinedFilled,
///    label: "Label",
///    labelUppercased: true,
///    labelColor: .primaryFont
/// )
///```
///
/// ```swift
/// FSlider(
///    value: $sliderValue,
///    range: 0...1,
///    step: 0.01,
///    size: .medium,
///    sizingMode: .fillContainer,
///    alignment: .left,
///    displayedValue: .twoDigitsDouble(sliderValue),
///    displayedValueStyle: .plain,
///    shortenDisplayedValue: true,
///    displayedValueColor: .primaryAccent,
///    badgeStyle: .plain,
/// )
///```
public struct FSlider: View {
    @Binding private var value: Double
    private let range: ClosedRange<Double>
    private let step: Double
    
    private let size: FSliderSize
    private let sizingMode: FSliderSizingMode
    private let alignment: FSliderAlignment
    
    private let displayedValue: FValueType
    private let displayedValueStyle: FSliderValueStyle
    private let shortenDisplayedValue: Bool
    private let displayedValueColor: Color
    private let badgeStyle: FBadgeStyle
    
    private let label: String?
    private let labelUppercased: Bool?
    private let labelColor: Color?
    
    private let width: CGFloat?
    
    public init(
        value: Binding<Double>,
        range: ClosedRange<Double>,
        step: Double,
        size: FSliderSize,
        sizingMode: FSliderSizingMode,
        alignment: FSliderAlignment,
        displayedValue: FValueType,
        displayedValueStyle: FSliderValueStyle,
        shortenDisplayedValue: Bool,
        displayedValueColor: Color,
        badgeStyle: FBadgeStyle,
        label: String?,
        labelUppercased: Bool?,
        labelColor: Color?,
        width: CGFloat? = nil
    ) {
        self._value = value
        self.range = range
        self.step = step
        self.size = size
        self.sizingMode = sizingMode
        self.alignment = alignment
        self.displayedValueStyle = displayedValueStyle
        self.displayedValue = displayedValue
        self.shortenDisplayedValue = shortenDisplayedValue
        self.displayedValueColor = displayedValueColor
        self.badgeStyle = badgeStyle
        self.label = label
        self.labelUppercased = labelUppercased
        self.labelColor = labelColor
        self.width = width
    }
    
    public init(
        value: Binding<Double>,
        range: ClosedRange<Double>,
        step: Double,
        size: FSliderSize,
        sizingMode: FSliderSizingMode,
        alignment: FSliderAlignment,
        displayedValue: FValueType,
        displayedValueStyle: FSliderValueStyle,
        shortenDisplayedValue: Bool,
        displayedValueColor: Color,
        badgeStyle: FBadgeStyle,
        width: CGFloat? = nil
    ) {
        self._value = value
        self.range = range
        self.step = step
        self.size = size
        self.sizingMode = sizingMode
        self.alignment = alignment
        self.displayedValueStyle = displayedValueStyle
        self.displayedValue = displayedValue
        self.shortenDisplayedValue = shortenDisplayedValue
        self.displayedValueColor = displayedValueColor
        self.badgeStyle = badgeStyle
        self.label = nil
        self.labelUppercased = nil
        self.labelColor = nil
        self.width = width
    }
    
    /// Defines label size based on ``FSliderSize``
    /// - Returns: ``FTitleSize``
    private var labelFont: Font {
        if let labelUppercased {
            switch size {
            case .small:
                return .labelSM
            case .medium:
                return .labelMD
            case .large:
                return .labelLG
            }
        } else {
            switch size {
            case .small:
                return .bodyMD
            case .medium:
                return .bodyLG
            case .large:
                return .bodyXL
            }
        }
    }
    
    /// Defines data label size based on ``FSliderSize``
    /// - Returns: ``FDataLabelSize``
    private var dataLabelSize: FDataLabelSize {
        switch size {
        case .large:
            return .medium
        case .medium:
            return .small
        case .small:
            return .small
        }
    }
    
    /// Defines badge size based on ``FSliderSize``
    /// - Returns: ``FBadgeSize``
    private var badgeSize: FBadgeSize {
        switch size {
        case .large:
            return .small
        case .medium:
            return .extraSmall
        case .small:
            return .extraSmall
        }
    }
    
    /// Defines padding size between the slider and the label based on ``FSliderSize``
    /// - Returns: ``CGFloat``
    private func getVerticalPadding() -> CGFloat {
        switch size {
        case .small:
            return 2
        case .medium:
            return 4
        case .large:
            return 2
        }
    }
    
    /// Defines padding size between the label and the dispalyed value based on ``FSliderSize``
    /// - Returns: ``CGFloat``
    private func getHorizontalPadding() -> CGFloat {
        switch size {
        case .small:
            return 4
        case .medium:
            return 6
        case .large:
            return 8
        }
    }
    
    /// Label placement
    @ViewBuilder
    private var labelContent: some View {
        if let label, let labelUppercased, let labelColor {
            Text(labelUppercased ? label.uppercased() : label)
                .font(labelFont)
                .foregroundStyle(labelColor)
        }
    }
    
    /// Displayed value placement
    @ViewBuilder
    private var displayedValueContent: some View {
        switch displayedValueStyle {
        case .plain:
            FDataLabel(
                style: .plain,
                size: dataLabelSize,
                sizingMode: .hugContents,
                alignment: .right,
                value: displayedValue,
                shortenValue: shortenDisplayedValue,
                valueColor: displayedValueColor,
                backgroundColor: .clear
            )
        case .badge:
            FBadge(
                label: displayedValue,
                shortenLabel: shortenDisplayedValue,
                type: .rectangle,
                style: badgeStyle,
                size: badgeSize,
                sizingMode: .hugContents,
                color: displayedValueColor
            )
        }
    }
    
    /// Slider placement
    @ViewBuilder
    private var sliderContent: some View {
        Slider(
            value: $value,
            in: range,
            step: step
        )
    }
    
    /// Defines placement of the label and badge based on ``FSliderAlignment``
    @ViewBuilder
    private var topContent: some View {
        switch alignment {
        case .left:
            HStack(alignment: .firstTextBaseline, spacing: getHorizontalPadding()) {
                labelContent
                Spacer()
                displayedValueContent
            }
        case .right:
            HStack(alignment: .firstTextBaseline, spacing: getHorizontalPadding()) {
                displayedValueContent
                Spacer()
                labelContent
            }
        }
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: getVerticalPadding()) {
            topContent
            sliderContent
        }
        .frame(width: width)
    }
}
