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

/// Badge with 40 appearances
///
/// ``FBadgeType``
///
/// ``FBadgeStyle``
///
/// ``FComponentSize``
/// 
/// ``FHorizontalSizingMode``
///
/// ``FVerticalSizingMode``
///
/// > Note:
/// `.fillContainer` in `FHorizontalSizingMode` will not be applied to `.circle` `FBadgeType`.
///
/// ```swift
/// FBadge(
///    type: .rectangle,
///    style: .outlinedFilled,
///    size: .medium,
///    horizontalSizingMode: .hugContents,
///    label: "Label",
///    color: .primaryAccent
/// )
///```
public struct FBadge: View {
    private let label: FValueType
    private let shortenLabel: Bool
    private let type: FBadgeType
    private let style: FBadgeStyle
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let verticalSizingMode: FVerticalSizingMode
    private let color: Color
    private let labelColor: Color?
    private let width: CGFloat?
    private let height: CGFloat?
    
    public init(
        label: FValueType,
        shortenLabel: Bool,
        type: FBadgeType,
        style: FBadgeStyle,
        size: FComponentSize,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        color: Color,
        labelColor: Color? = nil,
        width: CGFloat? = nil,
        height: CGFloat? = nil
    ) {
        self.label = label
        self.shortenLabel = shortenLabel
        self.type = type
        self.style = style
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.color = color
        self.labelColor = labelColor
        self.width = width
        self.height = height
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
        case .string, .date:
            switch size {
            case .extraExtraSmall: return .title3XS(weight: .bold)
            case .extraSmall: return .title2XS(weight: .bold)
            case .small: return .titleXS(weight: .bold)
            case .medium: return .titleM(weight: .semibold)
            case .large: return .titleL(weight: .bold)
            case .extraLarge: return .titleXL(weight: .bold)
            case .extraExtraLarge: return .title2XL(weight: .bold)
            }
        default:
            switch size {
            case .extraExtraSmall: return .numberXS(weight: .bold)
            case .extraSmall: return .numberS(weight: .semibold)
            case .small: return .numberM(weight: .semibold)
            case .medium: return .numberXL(weight: .semibold)
            case .large: return .number2XL(weight: .semibold)
            case .extraLarge: return .number3XL(weight: .semibold)
            case .extraExtraLarge: return .number4XL(weight: .semibold)
            }
        }
    }
    
    private func getHorizontalPaddings() -> CGFloat {
        switch size {
        case .extraExtraSmall: return .padding3XS
        case .extraSmall: return .padding2XS
        case .small: return .paddingXS
        case .medium: return .paddingM
        case .large: return .paddingL
        case .extraLarge: return .paddingXL
        case .extraExtraLarge: return .padding2XL
        }
    }
    
    private func getVerticalPaddings() -> CGFloat {
        switch size {
        case .extraExtraSmall: return .paddingFixed1
        case .extraSmall: return .paddingFixed1
        case .small: return .padding4XS
        case .medium: return .padding3XS
        case .large: return .padding2XS
        case .extraLarge: return .paddingXS
        case .extraExtraLarge: return .paddingS
        }
    }
    
    private func getCornerRadius() -> CGFloat {
        switch size {
        case .extraExtraSmall: return .radiusFixed1
        case .extraSmall: return .radius4XS
        case .small: return .radius4XS
        case .medium: return .radius3XS
        case .large: return .radius2XS
        case .extraLarge: return .radiusXS
        case .extraExtraLarge: return .radiusS
        }
    }
    
    private func getOutlineWidth() -> CGFloat {
        switch size {
        case .extraExtraSmall: return 0.1
        case .extraSmall: return 0.2
        case .small: return 0.4
        case .medium: return 0.6
        case .large: return 0.8
        case .extraLarge: return 1
        case .extraExtraLarge: return 1.2
        }
    }
    
    private func getCircleSize() -> CGFloat {
        switch size {
        case .extraExtraSmall: return .heightXS
        case .extraSmall: return .heightS
        case .small: return .heightM
        case .medium: return .heightL
        case .large: return .heightXL
        case .extraLarge: return .height2XL
        case .extraExtraLarge: return .height3XL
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
                        if horizontalSizingMode == .fillContainer {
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
                        if horizontalSizingMode == .fillContainer {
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
    
    @ViewBuilder
    public var body: some View {
        if type == .circle {
            content
        } else {
            content.fSizing(
                horizontalSizingMode: horizontalSizingMode,
                verticalSizingMode: verticalSizingMode,
                width: width,
                height: height
            )
        }
    }
}
