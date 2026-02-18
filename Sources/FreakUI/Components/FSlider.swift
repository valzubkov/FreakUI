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
    nonisolated(unsafe) public static var allCases: [FSliderSize] = [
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
    nonisolated(unsafe) public static var allCases: [FSliderSizingMode] = [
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
    nonisolated(unsafe) public static var allCases: [FSliderAlignment] = [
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
    nonisolated(unsafe) public static var allCases: [FSliderValueStyle] = [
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
/// ``FSliderSize``
///
/// ``FSliderSizingMode``
///
/// ``FSliderAlignment``
///
/// ``FSliderValueStyle``
///
/// > Note:
/// The alignment refers to the label position, with the displayed value
/// taking the opposite position.
///
/// > Note:
/// `label` is optional. You can choose to initialise `FSlider` with `label` and `displayedValue` or only with `displayedValue`
///
/// > Tip:
/// If you choose `.plain` style of `FSliderValueStyle`, then set `badgeStyle` to `.plain`.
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
    
    private let caption: String?
    private let captionColor: Color?
    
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
        caption: String? = nil,
        captionColor: Color? = nil,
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
        self.caption = caption
        self.captionColor = captionColor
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
        caption: String? = nil,
        captionColor: Color? = nil,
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
        self.caption = caption
        self.captionColor = captionColor
        self.label = nil
        self.labelUppercased = nil
        self.labelColor = nil
        self.width = width
    }
    
    private func getLabelFont() -> Font {
        if labelUppercased == true {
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
    
    private func getCaptionFont() -> Font {
        switch size {
        case .small:
            return .numberMD
        case .medium:
            return .numberLG
        case .large:
            return .numberXL
        }
    }
    
    private func getFDataLabelSize() -> FDataLabelSize {
        switch size {
        case .large:
            return .medium
        case .medium:
            return .small
        case .small:
            return .small
        }
    }
    
    private func getBadgeSize() -> FBadgeSize {
        switch size {
        case .large:
            return .small
        case .medium:
            return .extraSmall
        case .small:
            return .extraSmall
        }
    }
    
    private func getVerticalPadding() -> CGFloat {
        switch size {
        case .small:
            return .padding4XS
        case .medium:
            return .padding3XS
        case .large:
            return .padding2XS
        }
    }
    
    private func getHorizontalPadding() -> CGFloat {
        switch size {
        case .small:
            return .padding3XS
        case .medium:
            return .padding2XS
        case .large:
            return .paddingXS
        }
    }
    
    private func getCaptionPadding() -> CGFloat {
        switch size {
        case .small:
            return .padding3XS
        case .medium:
            return .padding2XS
        case .large:
            return .paddingXS
        }
    }
    
    @ViewBuilder
    private var labelContent: some View {
        if let label, let labelUppercased, let labelColor {
            Text(labelUppercased ? label.uppercased() : label)
                .font(getLabelFont())
                .foregroundStyle(labelColor)
        }
    }
    
    @ViewBuilder
    private var rightDataLabelDisplayedValuePosition: some View {
        if let caption, let captionColor {
            FDataLabel(
                style: .plain,
                size: getFDataLabelSize(),
                sizingMode: .hugContents,
                alignment: .right,
                value: displayedValue,
                shortenValue: shortenDisplayedValue,
                valueColor: displayedValueColor,
                caption: .string(caption),
                captionColor: captionColor,
                backgroundColor: .clear
            )
        } else {
            FDataLabel(
                style: .plain,
                size: getFDataLabelSize(),
                sizingMode: .hugContents,
                alignment: .right,
                value: displayedValue,
                shortenValue: shortenDisplayedValue,
                valueColor: displayedValueColor,
                backgroundColor: .clear
            )
        }
    }
    
    @ViewBuilder
    private var leftDataLabelDisplayedValuePosition: some View {
        if let caption, let captionColor {
            FDataLabel(
                style: .plain,
                size: getFDataLabelSize(),
                sizingMode: .hugContents,
                alignment: .left,
                value: displayedValue,
                shortenValue: shortenDisplayedValue,
                valueColor: displayedValueColor,
                caption: .string(caption),
                captionColor: captionColor,
                backgroundColor: .clear
            )
        } else {
            FDataLabel(
                style: .plain,
                size: getFDataLabelSize(),
                sizingMode: .hugContents,
                alignment: .left,
                value: displayedValue,
                shortenValue: shortenDisplayedValue,
                valueColor: displayedValueColor,
                backgroundColor: .clear
            )
        }
    }
    
    @ViewBuilder
    private var rightBadgeDisplayedValuePosition: some View {
        if let caption, let captionColor {
            HStack(alignment: .firstTextBaseline, spacing: getCaptionPadding()) {
                Text(caption)
                    .font(getCaptionFont())
                    .foregroundStyle(captionColor)
                
                FBadge(
                    label: displayedValue,
                    shortenLabel: shortenDisplayedValue,
                    type: .rectangle,
                    style: badgeStyle,
                    size: getBadgeSize(),
                    sizingMode: .hugContents,
                    color: displayedValueColor
                )
            }
        } else {
            FBadge(
                label: displayedValue,
                shortenLabel: shortenDisplayedValue,
                type: .rectangle,
                style: badgeStyle,
                size: getBadgeSize(),
                sizingMode: .hugContents,
                color: displayedValueColor
            )
        }
    }
    
    @ViewBuilder
    private var leftBadgeDisplayedValuePosition: some View {
        if let caption, let captionColor {
            HStack(alignment: .firstTextBaseline, spacing: getCaptionPadding()) {
                FBadge(
                    label: displayedValue,
                    shortenLabel: shortenDisplayedValue,
                    type: .rectangle,
                    style: badgeStyle,
                    size: getBadgeSize(),
                    sizingMode: .hugContents,
                    color: displayedValueColor
                )
                
                Text(caption)
                    .font(getCaptionFont())
                    .foregroundStyle(captionColor)
            }
        } else {
            FBadge(
                label: displayedValue,
                shortenLabel: shortenDisplayedValue,
                type: .rectangle,
                style: badgeStyle,
                size: getBadgeSize(),
                sizingMode: .hugContents,
                color: displayedValueColor
            )
        }
    }
    
    @ViewBuilder
    private var displayedValueContent: some View {
        switch displayedValueStyle {
        case .plain:
            switch alignment {
            case .left:
                leftDataLabelDisplayedValuePosition
            case .right:
                rightDataLabelDisplayedValuePosition
            }
        case .badge:
            switch alignment {
            case .left:
                leftBadgeDisplayedValuePosition
            case .right:
                rightBadgeDisplayedValuePosition
            }
        }
    }
    
    @ViewBuilder
    private var sliderContent: some View {
        Slider(
            value: $value,
            in: range,
            step: step
        )
    }
    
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
