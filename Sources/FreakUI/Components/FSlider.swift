//
//  FSlider.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 24.04.2025.
//

import SwiftUI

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
/// ``FComponentSize``
///
/// ``FHorizontalSizingMode``
///
/// ``FVerticalSizingMode``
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
///    horizontalSizingMode: .fillContainer,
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
///    horizontalSizingMode: .fillContainer,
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
    
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let verticalSizingMode: FVerticalSizingMode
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
    private let height: CGFloat?
    
    public init(
        value: Binding<Double>,
        range: ClosedRange<Double>,
        step: Double,
        size: FComponentSize,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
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
        width: CGFloat? = nil,
        height: CGFloat? = nil
    ) {
        self._value = value
        self.range = range
        self.step = step
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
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
        self.height = height
    }
    
    public init(
        value: Binding<Double>,
        range: ClosedRange<Double>,
        step: Double,
        size: FComponentSize,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        alignment: FSliderAlignment,
        displayedValue: FValueType,
        displayedValueStyle: FSliderValueStyle,
        shortenDisplayedValue: Bool,
        displayedValueColor: Color,
        badgeStyle: FBadgeStyle,
        caption: String? = nil,
        captionColor: Color? = nil,
        width: CGFloat? = nil,
        height: CGFloat? = nil
    ) {
        self._value = value
        self.range = range
        self.step = step
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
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
        self.height = height
    }
    
    private func getLabelFont() -> Font {
        if labelUppercased == true {
            switch size {
            case .extraExtraSmall: return .label3XS(weight: .regular)
            case .extraSmall: return .label2XS(weight: .regular)
            case .small: return .labelXS(weight: .regular)
            case .medium: return .labelM(weight: .regular)
            case .large: return .labelL(weight: .medium)
            case .extraLarge: return .labelXL(weight: .medium)
            case .extraExtraLarge: return .label2XL(weight: .medium)
            }
        } else {
            switch size {
            case .extraExtraSmall: return .bodyXS(weight: .regular)
            case .extraSmall: return .bodyS(weight: .regular)
            case .small: return .bodyM(weight: .regular)
            case .medium: return .bodyM(weight: .medium)
            case .large: return .bodyL(weight: .medium)
            case .extraLarge: return .bodyXL(weight: .medium)
            case .extraExtraLarge: return .body2XL(weight: .medium)
            }
        }
    }
    
    private func getCaptionFont() -> Font {
        switch size {
        case .extraExtraSmall: return .numberS(weight: .semibold)
        case .extraSmall: return .numberM(weight: .semibold)
        case .small: return .numberL(weight: .semibold)
        case .medium: return .numberXL(weight: .semibold)
        case .large: return .number2XL(weight: .semibold)
        case .extraLarge: return .number3XL(weight: .semibold)
        case .extraExtraLarge: return .number4XL(weight: .semibold)
        }
    }
    
    private func getBadgeSize() -> FComponentSize {
        switch size {
        case .extraExtraSmall: return .extraExtraSmall
        case .extraSmall: return .extraExtraSmall
        case .small: return .extraSmall
        case .medium: return .small
        case .large: return .medium
        case .extraLarge: return .large
        case .extraExtraLarge: return .extraLarge
        }
    }
    
    private func getVerticalPadding() -> CGFloat {
        switch size {
        case .extraExtraSmall: return .padding4XS
        case .extraSmall: return .padding4XS
        case .small: return .padding3XS
        case .medium: return .padding2XS
        case .large: return .paddingXS
        case .extraLarge: return .paddingS
        case .extraExtraLarge: return .paddingM
        }
    }
    
    private func getHorizontalPadding() -> CGFloat {
        switch size {
        case .extraExtraSmall: return .padding4XS
        case .extraSmall: return .padding3XS
        case .small: return .padding2XS
        case .medium: return .paddingXS
        case .large: return .paddingS
        case .extraLarge: return .paddingM
        case .extraExtraLarge: return .paddingL
        }
    }
    
    private func getCaptionPadding() -> CGFloat {
        switch size {
        case .extraExtraSmall: return .padding4XS
        case .extraSmall: return .padding3XS
        case .small: return .padding2XS
        case .medium: return .paddingXS
        case .large: return .paddingS
        case .extraLarge: return .paddingM
        case .extraExtraLarge: return .paddingL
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
                size: size,
                horizontalSizingMode: .hugContents,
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
                size: size,
                horizontalSizingMode: .hugContents,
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
                size: size,
                horizontalSizingMode: .hugContents,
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
                size: size,
                horizontalSizingMode: .hugContents,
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
                    horizontalSizingMode: .hugContents,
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
                horizontalSizingMode: .hugContents,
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
                    horizontalSizingMode: .hugContents,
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
                horizontalSizingMode: .hugContents,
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
        .fSizing(horizontalSizingMode: horizontalSizingMode, verticalSizingMode: verticalSizingMode, width: width, height: height)
    }
}
