//
//  FBadge.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 15.11.2024.
//

import SwiftUI

public enum FBadgeType {
    case circle
    case rectangle
}

extension FBadgeType: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FBadgeType] = [
        .rectangle,
        .circle
    ]
    
    public var displayName: String {
        switch self {
        case .rectangle:
            return "Rectangle"
        case .circle:
            return "Circle"
        }
    }
}

public enum FBadgeStyle {
    case solid
    case outlinedFilled
}

extension FBadgeStyle: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FBadgeStyle] = [
        .solid,
        .outlinedFilled
    ]
    
    public var displayName: String {
        switch self {
        case .solid:
            return "Solid"
        case .outlinedFilled:
            return "Outlined Filled"
        }
    }
}

public enum FBadgeSize {
    case large
    case medium
    case small
    case extraSmall
    case chartMarker
}

extension FBadgeSize: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FBadgeSize] = [
        .large,
        .medium,
        .small,
        .extraSmall,
        .chartMarker
    ]
    
    public var displayName: String {
        switch self {
        case .large:
            return "Large"
        case .medium:
            return "Medium"
        case .small:
            return "Small"
        case .extraSmall:
            return "Extra Small"
        case .chartMarker:
            return "Chart Marker"
        }
    }
}

public enum FBadgeSizingMode {
    case fillContainer
    case hugContents
}

extension FBadgeSizingMode: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FBadgeSizingMode] = [
        .hugContents,
        .fillContainer
    ]
    
    public var displayName: String {
        switch self {
        case .hugContents:
            return "Hug"
        case .fillContainer:
            return "Fill"
        }
    }
}

/// Badge with 40 appearances
///
/// ``FBadgeType``
///
/// ``FBadgeStyle``
///
/// ``FBadgeSize``
/// 
/// ``FBadgeSizingMode``
///
/// > Note:
/// `.fillContainer` `FBadgeSizingMode` will not be applied to `.cirlce` `FBadgeType`
///
/// ```swift
/// FBadge(
///    type: .rectangle,
///    style: .outlinedFilled,
///    size: .medium,
///    sizingMode: .hugContents,
///    label: "Label",
///    color: .primaryAccent
/// )
///```
public struct FBadge: View {
    private let label: FValueType
    private let shortenLabel: Bool
    private let type: FBadgeType
    private let style: FBadgeStyle
    private let size: FBadgeSize
    private let sizingMode: FBadgeSizingMode
    private let color: Color
    private let labelColor: Color?
    
    public init(
        label: FValueType,
        shortenLabel: Bool,
        type: FBadgeType,
        style: FBadgeStyle,
        size: FBadgeSize,
        sizingMode: FBadgeSizingMode,
        color: Color,
        labelColor: Color? = nil
    ) {
        self.label = label
        self.shortenLabel = shortenLabel
        self.type = type
        self.style = style
        self.size = size
        self.sizingMode = sizingMode
        self.color = color
        self.labelColor = labelColor
    }
    
    private func getLabel() -> String {
        if shortenLabel {
            return label.formattedValue()
        }
        return label.plainValue()
    }
    
    private var firstTwoLettersOfLabel: String {
        return String(getLabel().prefix(2))
    }
    
    private func getLabelFont() -> Font {
        switch label {
        case .int:
            switch size {
            case .large:
                return .numberXL
            case .medium:
                return .numberLG
            case .small:
                return .numberMD
            case .extraSmall:
                return .numberSM
            case .chartMarker:
                return .numberXS
            }
        case .signedInt:
            switch size {
            case .large:
                return .numberXL
            case .medium:
                return .numberLG
            case .small:
                return .numberMD
            case .extraSmall:
                return .numberSM
            case .chartMarker:
                return .numberXS
            }
        case .double:
            switch size {
            case .large:
                return .numberXL
            case .medium:
                return .numberLG
            case .small:
                return .numberMD
            case .extraSmall:
                return .numberSM
            case .chartMarker:
                return .numberXS
            }
        case .signedDouble:
            switch size {
            case .large:
                return .numberXL
            case .medium:
                return .numberLG
            case .small:
                return .numberMD
            case .extraSmall:
                return .numberSM
            case .chartMarker:
                return .numberXS
            }
        case .twoDigitsDouble:
            switch size {
            case .large:
                return .numberXL
            case .medium:
                return .numberLG
            case .small:
                return .numberMD
            case .extraSmall:
                return .numberSM
            case .chartMarker:
                return .numberXS
            }
        case .decimal:
            switch size {
            case .large:
                return .numberXL
            case .medium:
                return .numberLG
            case .small:
                return .numberMD
            case .extraSmall:
                return .numberSM
            case .chartMarker:
                return .numberXS
            }
        case .signedDecimal:
            switch size {
            case .large:
                return .numberXL
            case .medium:
                return .numberLG
            case .small:
                return .numberMD
            case .extraSmall:
                return .numberSM
            case .chartMarker:
                return .numberXS
            }
        case .twoDigitsDecimal:
            switch size {
            case .large:
                return .numberXL
            case .medium:
                return .numberLG
            case .small:
                return .numberMD
            case .extraSmall:
                return .numberSM
            case .chartMarker:
                return .numberXS
            }
        case .string:
            switch size {
            case .large:
                return .titleLG
            case .medium:
                return .titleMD
            case .small:
                return .titleSM
            case .extraSmall:
                return .titleXS
            case .chartMarker:
                return .numberXS
            }
        case .date:
            switch size {
            case .large:
                return .titleLG
            case .medium:
                return .titleMD
            case .small:
                return .titleSM
            case .extraSmall:
                return .titleXS
            case .chartMarker:
                return .numberXS
            }
        }
        
    }
    
    private func getHorizontalPaddings() -> CGFloat {
        switch size {
        case .large:
            return .paddingL
        case .medium:
            return .paddingM
        case .small:
            return .paddingS
        case .extraSmall:
            return .paddingXS
        case .chartMarker:
            return .padding3XS
        }
    }
    
    private func getVerticalPaddings() -> CGFloat {
        switch size {
        case .large:
            return .padding2XS
        case .medium:
            return .padding3XS
        case .small:
            return .padding4XS
        case .extraSmall:
            return .paddingFixed1
        case .chartMarker:
            return .paddingFixed1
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
        case .extraSmall:
            return .radius4XS
        case .chartMarker:
            return .radiusFixed1
        }
    }
    
    private func getOutlineWidth() -> CGFloat {
        switch size {
        case .large:
            return 0.8
        case .medium:
            return 0.6
        case .small:
            return 0.4
        case .extraSmall:
            return 0.2
        case .chartMarker:
            return 0.1
        }
    }
    
    private func getCircleSize() -> CGFloat {
        switch size {
        case .large:
            return .heightXL
        case .medium:
            return .heightL
        case .small:
            return .heightM
        case .extraSmall:
            return .heightS
        case .chartMarker:
            return .heightXS
        }
    }
    
    @ViewBuilder
    private var content: some View {
        switch type {
        case .circle:
            switch style {
            case .solid:
                VStack {
                    if let labelColor {
                        Text(firstTwoLettersOfLabel)
                            .font(getLabelFont())
                            .foregroundStyle(labelColor)
                    } else {
                        Text(firstTwoLettersOfLabel)
                            .font(getLabelFont())
                            .foregroundStyle(.white)
                    }
                }
                .frame(width: getCircleSize(), height: getCircleSize())
                .background(Color(color))
                .cornerRadius(50)
            case .outlinedFilled:
                VStack {
                    Text(firstTwoLettersOfLabel)
                        .font(getLabelFont())
                }
                .frame(width: getCircleSize(), height: getCircleSize())
                .foregroundStyle(color)
                .background(Color(color).opacity(0.1))
                .cornerRadius(50)
            }
        case .rectangle:
            switch style {
            case .solid:
                VStack {
                    HStack(alignment: .center) {
                        if let labelColor {
                            Text(getLabel())
                                .font(getLabelFont())
                                .foregroundStyle(labelColor)
                                .singleLineLimit()
                        } else {
                            Text(getLabel())
                                .font(getLabelFont())
                                .foregroundStyle(.white)
                                .singleLineLimit()
                        }
                        if sizingMode == .fillContainer {
                            Spacer()
                        }
                    }
                    .paddings(
                        left: getHorizontalPaddings(),
                        right: getHorizontalPaddings(),
                        top: getVerticalPaddings(),
                        bottom: getVerticalPaddings()
                    )
                }
                .background(Color(color))
                .cornerRadius(getCornerRadius())
            case .outlinedFilled:
                VStack {
                    HStack(alignment: .center) {
                        Text(getLabel())
                            .font(getLabelFont())
                            .singleLineLimit()
                        if sizingMode == .fillContainer {
                            Spacer()
                        }
                    }
                    .foregroundStyle(color)
                    .paddings(
                        left: getHorizontalPaddings(),
                        right: getHorizontalPaddings(),
                        top: getVerticalPaddings(),
                        bottom: getVerticalPaddings()
                    )
                }
                .background(Color(color).opacity(0.1))
                .cornerRadius(getCornerRadius())
                .overlay(
                    RoundedRectangle(cornerRadius: getCornerRadius())
                        .stroke(Color(color), lineWidth: getOutlineWidth())
                )
            }
        }
    }
    
    public var body: some View {
        content
    }
}
