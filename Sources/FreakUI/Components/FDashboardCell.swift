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

public enum FDashboardCellSize {
    case large
    case medium
    case small
}

extension FDashboardCellSize: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FDashboardCellSize] = [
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
            return "PLain"
        case .badge:
            return "Badge"
        }
    }
}

/// Dashboard data cell with 2 types and 24 appearances
///
/// ``FDashboardCellType``
///
/// ``FDashboardCellSize``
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
    private let size: FDashboardCellSize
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
    
    private let height: CGFloat?
    private let backgroundColor: Color
    
    private let navigateTo: (() -> Void)?
    private let isDisabled: Bool?
    
    /// For `withNavigatio`` type of `FDashboardCellType`
    public init(
        type: FDashboardCellType,
        size: FDashboardCellSize,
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
        height: CGFloat? = nil,
        backgroundColor: Color,
        navigateTo: @escaping () -> Void,
        isDisabled: Bool?
    ) {
        self.type = type
        self.size = size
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
        self.height = height
        self.backgroundColor = backgroundColor
        self.navigateTo = navigateTo
        self.isDisabled = isDisabled
    }
    
    /// For `plain` type of `FDashboardCellType`
    public init(
        type: FDashboardCellType,
        size: FDashboardCellSize,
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
        height: CGFloat? = nil,
        backgroundColor: Color
    ) {
        self.type = type
        self.size = size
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
        case .large:
            return .bodyMD
        case .medium:
            return .bodySM
        case .small:
            return .bodySM
        }
    }
    
    private func getChevronFont() -> Font {
        switch size {
        case .large:
            return .bodyMD
        case .medium:
            return .bodySM
        case .small:
            return .bodySM
        }
    }
    
    private func getLabelPadding() -> CGFloat {
        switch size {
        case .large:
            return .padding2XS
        case .medium:
            return .padding3XS
        case .small:
            return .padding4XS
        }
    }
    
    private func getMainPadding() -> CGFloat {
        switch size {
        case .large:
            return .paddingS
        case .medium:
            return .paddingXS
        case .small:
            return .padding2XS
        }
    }
    
    private func getDataLabelSize() -> FDataLabelSize {
        switch size {
        case .large:
            return .large
        case .medium:
            return .medium
        case .small:
            return .small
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
        case .large:
            return .bodyLG
        case .medium:
            return .bodyMD
        case .small:
            return .bodySM
        }
    }
    
    private func getHorizontalCellPaddings() -> CGFloat {
        switch size {
        case .large:
            return .padding2XS
        case .medium:
            return .padding3XS
        case .small:
            return .padding4XS
        }
    }
    
    private func getBadgeSize() -> FBadgeSize {
        switch size {
        case .large:
            return .small
        case .medium:
            return .extraSmall
        case .small:
            return .chartMarker
        }
    }
    
    private func getCornerRadius() -> CGFloat {
        switch size {
        case .large:
            return .radius2XS
        case .medium:
            return .radius3XS
        case .small:
            return .radius4XS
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
                            size: getDataLabelSize(),
                            sizingMode: .hugContents,
                            alignment: .left,
                            value: value,
                            shortenValue: shortenValue,
                            valueColor: valueColor,
                            label: valueCaption
                        )
                    } else {
                        FDataLabel(
                            style: .plain,
                            size: getDataLabelSize(),
                            sizingMode: .hugContents,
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
                                sizingMode: .hugContents,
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
                            size: getDataLabelSize(),
                            sizingMode: .hugContents,
                            alignment: .left,
                            value: value,
                            shortenValue: shortenValue,
                            valueColor: valueColor,
                            label: valueCaption
                        )
                    } else {
                        FDataLabel(
                            style: .plain,
                            size: getDataLabelSize(),
                            sizingMode: .hugContents,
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
                                sizingMode: .hugContents,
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
                            size: getDataLabelSize(),
                            sizingMode: .hugContents,
                            alignment: .right,
                            value: value,
                            shortenValue: shortenValue,
                            valueColor: valueColor,
                            label: valueCaption
                        )
                    } else {
                        FDataLabel(
                            style: .plain,
                            size: getDataLabelSize(),
                            sizingMode: .hugContents,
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
                                sizingMode: .hugContents,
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
                                size: getDataLabelSize(),
                                sizingMode: .hugContents,
                                alignment: .left,
                                value: value,
                                shortenValue: shortenValue,
                                valueColor: valueColor,
                                label: valueCaption
                            )
                        } else {
                            FDataLabel(
                                style: .plain,
                                size: getDataLabelSize(),
                                sizingMode: .hugContents,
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
                                sizingMode: .hugContents,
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
                .frame(height: height)
        }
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
