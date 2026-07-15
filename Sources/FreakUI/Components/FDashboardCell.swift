//
//  FDashboardCell.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 13.03.2025.
//

import SwiftUI

public enum FDashboardCellType {
    case plain
    case withNavigation
}

extension FDashboardCellType: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FDashboardCellType] = [
        .plain,
        .withNavigation
    ]
    
    public var displayName: String {
        switch self {
        case .plain:
            return "Plain"
        case .withNavigation:
            return "With Navigation"
        }
    }
}

public enum FDashboardCellAlignment {
    case left
    case center
    case right
    case balanced
}

extension FDashboardCellAlignment: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FDashboardCellAlignment] = [
        .left,
        .center,
        .right,
        .balanced
    ]
    
    public var displayName: String {
        switch self {
        case .left:
            return "Left"
        case .center:
            return "Center"
        case .right:
            return "Right"
        case .balanced:
            return "Balanced"
        }
    }
}

public enum FDashboardCellCaptionType {
    case plain
    case badge
}

extension FDashboardCellCaptionType: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FDashboardCellCaptionType] = [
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

/// Dashboard data cell with 2 types and 24 appearances
///
/// ``FDashboardCellType``
///
/// ``FComponentSize``
///
/// ``FHorizontalSizingMode``
///
/// ``FVerticalSizingMode``
///
/// ``FDashboardCellAlignment``
///
/// ``FDashboardCellCaptionType``
///
/// > Note:
/// `FDashboardCell` can navigate to the view. In that case, choose the intializer with `navigateTo` option.
///
/// ```swift
/// FDashboardCell(
///    type: .plain,
///    size: .medium,
///    alignment: .left,
///    label: "Protein",
///    valueType: .int,
///    value: 120,
///    showValueCaption: true,
///    valueCaption: "g",
///    captionType: .badge,
///    captionValueType: .double,
///    caption: -20,
///    valueColor: .primaryFont
/// )
///```
///
///```swift
///FDashboardCell(
///    type: .withNavigation,
///    size: .large,
///    alignment: .right,
///    label: "Protein",
///    valueType: .int,
///    value: 120,
///    showValueCaption: true,
///    valueCaption: "g",
///    captionType: .plain,
///    captionValueType: .string,
///    caption: "Consumed",
///    valueColor: .primaryAccent,
///    height: 200,
///    navigateTo: {
///        // your view
///    },
///    isDisabled: false
///)
///```
public struct FDashboardCell: View {
    private let type: FDashboardCellType
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let verticalSizingMode: FVerticalSizingMode
    private let alignment: FDashboardCellAlignment
    private let label: String
    
    private let value: FValueType
    private let shortenValue: Bool
    private let showValueCaption: Bool
    private let valueCaption: String
    
    private let captionType: FDashboardCellCaptionType
    private let caption: FValueType
    private let shortenCaption: Bool
    
    private let valueColor: Color
    
    private let width: CGFloat?
    private let height: CGFloat?
    private let backgroundColor: Color
    
    private let navigateTo: (() -> Void)?
    private let isDisabled: Bool?
    
    /// For `withNavigation` type of `FDashboardCellType`
    public init(
        type: FDashboardCellType,
        size: FComponentSize,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        alignment: FDashboardCellAlignment,
        label: String,
        value: FValueType,
        shortenValue: Bool,
        showValueCaption: Bool,
        valueCaption: String,
        captionType: FDashboardCellCaptionType,
        caption: FValueType,
        shortenCaption: Bool,
        valueColor: Color,
        width: CGFloat? = nil,
        height: CGFloat? = nil,
        backgroundColor: Color,
        navigateTo: @escaping () -> Void,
        isDisabled: Bool?
    ) {
        self.type = type
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.alignment = alignment
        self.label = label
        self.value = value
        self.shortenValue = shortenValue
        self.showValueCaption = showValueCaption
        self.valueCaption = valueCaption
        self.captionType = captionType
        self.caption = caption
        self.shortenCaption = shortenCaption
        self.valueColor = valueColor
        self.width = width
        self.height = height
        self.backgroundColor = backgroundColor
        self.navigateTo = navigateTo
        self.isDisabled = isDisabled
    }
    
    /// For `plain` type of `FDashboardCellType`
    public init(
        type: FDashboardCellType,
        size: FComponentSize,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        alignment: FDashboardCellAlignment,
        label: String,
        value: FValueType,
        shortenValue: Bool,
        showValueCaption: Bool,
        valueCaption: String,
        captionType: FDashboardCellCaptionType,
        caption: FValueType,
        shortenCaption: Bool,
        valueColor: Color,
        width: CGFloat? = nil,
        height: CGFloat? = nil,
        backgroundColor: Color
    ) {
        self.type = type
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.alignment = alignment
        self.label = label
        self.value = value
        self.shortenValue = shortenValue
        self.showValueCaption = showValueCaption
        self.valueCaption = valueCaption
        self.captionType = captionType
        self.caption = caption
        self.shortenCaption = shortenCaption
        self.valueColor = valueColor
        self.width = width
        self.height = height
        self.backgroundColor = backgroundColor
        self.navigateTo = nil
        self.isDisabled = nil
    }
    
    @ViewBuilder
    private var labelContent: some View {
        if type == .withNavigation && !(isDisabled ?? true) {
            HStack(spacing: getLabelPadding()) {
                Text(label)
                    .font(getLabelFont())
                    .textCase(.uppercase)
                    .foregroundStyle(.secondaryFont)
                Image(systemName: "chevron.right")
                    .font(getChevronFont())
                    .foregroundStyle(.secondaryFont)
            }
            
        } else {
            HStack(spacing: getLabelPadding()) {
                Text(label)
                    .font(getLabelFont())
                    .textCase(.uppercase)
                    .foregroundStyle(.secondaryFont)
            }
        }
    }
    
    private func getLabelFont() -> Font {
        switch size {
        case .extraExtraSmall: return .label3XS(weight: .regular)
        case .extraSmall: return .label2XS(weight: .regular)
        case .small: return .labelXS(weight: .regular)
        case .medium: return .labelS(weight: .regular)
        case .large: return .labelM(weight: .regular)
        case .extraLarge: return .labelL(weight: .regular)
        case .extraExtraLarge: return .labelXL(weight: .regular)
        }
    }
    
    private func getChevronFont() -> Font {
        switch size {
        case .extraExtraSmall: return .icon2XS(weight: .regular)
        case .extraSmall: return .iconXS(weight: .regular)
        case .small: return .iconS(weight: .regular)
        case .medium: return .iconM(weight: .regular)
        case .large: return .iconL(weight: .regular)
        case .extraLarge: return .iconXL(weight: .regular)
        case .extraExtraLarge: return .icon2XL(weight: .regular)
        }
    }
    
    private func getLabelPadding() -> CGFloat {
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
    
    private func getMainPadding() -> CGFloat {
        switch size {
        case .extraExtraSmall: return .padding2XS
        case .extraSmall: return .paddingXS
        case .small: return .paddingS
        case .medium: return .paddingM
        case .large: return .paddingL
        case .extraLarge: return .paddingXL
        case .extraExtraLarge: return .padding2XL
        }
    }
    
    private func getCaption() -> String {
        if shortenCaption {
            return caption.formattedValue()
        }
        return caption.plainValue()
    }
    
    private func getCaptionFont() -> Font {
        switch size {
        case .extraExtraSmall: return .bodyXS(weight: .regular)
        case .extraSmall: return .bodyS(weight: .regular)
        case .small: return .bodyM(weight: .regular)
        case .medium: return .bodyL(weight: .regular)
        case .large: return .bodyXL(weight: .medium)
        case .extraLarge: return .body2XL(weight: .medium)
        case .extraExtraLarge: return .body3XL(weight: .medium)
        }
    }
    
    private func getHorizontalCellPaddings() -> CGFloat {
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
    
    private func getCornerRadius() -> CGFloat {
        switch size {
        case .extraExtraSmall: return .radius4XS
        case .extraSmall: return .radius4XS
        case .small: return .radius3XS
        case .medium: return .radius2XS
        case .large: return .radiusXS
        case .extraLarge: return .radiusS
        case .extraExtraLarge: return .radiusM
        }
    }
    
    @ViewBuilder
    private var mainCellContent: some View {
        switch alignment {
        case .left:
            HStack {
                VStack(alignment: .leading) {
                    if showValueCaption == true {
                        FDataLabel(
                            style: .plain,
                            size: size,
                            horizontalSizingMode: .hugContents,
                            alignment: .left,
                            value: value,
                            shortenValue: shortenValue,
                            valueColor: valueColor,
                            label: valueCaption
                        )
                    } else {
                        FDataLabel(
                            style: .plain,
                            size: size,
                            horizontalSizingMode: .hugContents,
                            alignment: .left,
                            value: value,
                            shortenValue: shortenValue,
                            valueColor: valueColor
                        )
                    }
                    Spacer()
                    HStack {
                        if captionType == .plain {
                            Text(getCaption())
                                .font(getCaptionFont())
                                .foregroundStyle(.secondaryFont)
                        } else {
                            FBadge(
                                label: caption,
                                shortenLabel: shortenCaption,
                                type: .rectangle,
                                style: .outlinedFilled,
                                size: getBadgeSize(),
                                horizontalSizingMode: .hugContents,
                                color: valueColor
                            )
                        }
                    }
                }
                .paddings(
                    left: getHorizontalCellPaddings(),
                    right: getHorizontalCellPaddings(),
                    top: 0,
                    bottom: 0
                )
                Spacer()
            }
        case .center:
            HStack {
                Spacer()
                VStack(alignment: .center) {
                    if showValueCaption == true {
                        FDataLabel(
                            style: .plain,
                            size: size,
                            horizontalSizingMode: .hugContents,
                            alignment: .left,
                            value: value,
                            shortenValue: shortenValue,
                            valueColor: valueColor,
                            label: valueCaption
                        )
                    } else {
                        FDataLabel(
                            style: .plain,
                            size: size,
                            horizontalSizingMode: .hugContents,
                            alignment: .left,
                            value: value,
                            shortenValue: shortenValue,
                            valueColor: valueColor
                        )
                    }
                    Spacer()
                    HStack {
                        if captionType == .plain {
                            Text(getCaption())
                                .font(getCaptionFont())
                                .foregroundStyle(.secondaryFont)
                        } else {
                            FBadge(
                                label: caption,
                                shortenLabel: shortenCaption,
                                type: .rectangle,
                                style: .outlinedFilled,
                                size: getBadgeSize(),
                                horizontalSizingMode: .hugContents,
                                color: valueColor
                            )
                        }
                    }
                }
                .paddings(
                    left: getHorizontalCellPaddings(),
                    right: getHorizontalCellPaddings(),
                    top: 0,
                    bottom: 0
                )
                Spacer()
            }
        case .right:
            HStack {
                Spacer()
                VStack(alignment: .trailing) {
                    if showValueCaption == true {
                        FDataLabel(
                            style: .plain,
                            size: size,
                            horizontalSizingMode: .hugContents,
                            alignment: .right,
                            value: value,
                            shortenValue: shortenValue,
                            valueColor: valueColor,
                            label: valueCaption
                        )
                    } else {
                        FDataLabel(
                            style: .plain,
                            size: size,
                            horizontalSizingMode: .hugContents,
                            alignment: .right,
                            value: value,
                            shortenValue: shortenValue,
                            valueColor: valueColor
                        )
                    }
                    Spacer()
                    HStack {
                        if captionType == .plain {
                            Text(getCaption())
                                .font(getCaptionFont())
                                .foregroundStyle(.secondaryFont)
                        } else {
                            FBadge(
                                label: caption,
                                shortenLabel: shortenCaption,
                                type: .rectangle,
                                style: .outlinedFilled,
                                size: getBadgeSize(),
                                horizontalSizingMode: .hugContents,
                                color: valueColor
                            )
                        }
                    }
                   
                }
                .paddings(
                    left: getHorizontalCellPaddings(),
                    right: getHorizontalCellPaddings(),
                    top: 0,
                    bottom: 0
                )
            }
        case .balanced:
            HStack {
                VStack(alignment: .center) {
                    HStack {
                        if showValueCaption == true {
                            FDataLabel(
                                style: .plain,
                                size: size,
                                horizontalSizingMode: .hugContents,
                                alignment: .left,
                                value: value,
                                shortenValue: shortenValue,
                                valueColor: valueColor,
                                label: valueCaption
                            )
                        } else {
                            FDataLabel(
                                style: .plain,
                                size: size,
                                horizontalSizingMode: .hugContents,
                                alignment: .left,
                                value: value,
                                shortenValue: shortenValue,
                                valueColor: valueColor
                            )
                        }
                        Spacer()
                    }
                    Spacer()
                    HStack {
                        Spacer()
                        if captionType == .plain {
                            Text(getCaption())
                                .font(getCaptionFont())
                                .foregroundStyle(.secondaryFont)
                        } else {
                            FBadge(
                                label: caption,
                                shortenLabel: shortenCaption,
                                type: .rectangle,
                                style: .outlinedFilled,
                                size: getBadgeSize(),
                                horizontalSizingMode: .hugContents,
                                color: valueColor
                            )
                        }
                    }
                }
                .paddings(
                    left: getHorizontalCellPaddings(),
                    right: getHorizontalCellPaddings(),
                    top: 0,
                    bottom: 0
                )
            }
        }
    }
    
    @ViewBuilder
    private var labelContentPlacement: some View {
        switch alignment {
        case .left:
            HStack {
                labelContent
                Spacer()
            }
        case .center:
            HStack {
                Spacer()
                labelContent
                Spacer()
            }
        case .right:
            HStack {
                Spacer()
                labelContent
            }
        case .balanced:
            HStack {
                labelContent
                Spacer()
            }
        }
    }
    
    @ViewBuilder
    private var content: some View {
        VStack(spacing: getMainPadding()) {
            labelContentPlacement
            
            mainCellContent
                .asBlock(
                    topPadding: 8,
                    leftPadding: 0,
                    rightPadding: 0,
                    bottomPadding: 6,
                    cornerRadius: getCornerRadius(),
                    backgroundColor: backgroundColor,
                    strokeColor: .clear,
                    lineWidth: 1
                )
        }
        .fSizing(
            horizontalSizingMode: horizontalSizingMode,
            verticalSizingMode: verticalSizingMode,
            width: width,
            height: height
        )
    }
    
    public var body: some View {
        if type == .withNavigation {
            Button {
                navigateTo?()
            } label: {
                content
            }
            .disabled(isDisabled ?? false)
        } else {
            content
        }
    }
}
