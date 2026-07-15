//
//  FDataLabel.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 15.12.2024.
//

import SwiftUI

public enum FDataLabelStyle {
    case plain
    case block
    case card
}

extension FDataLabelStyle: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FDataLabelStyle] = [
        .plain,
        .block,
        .card
    ]
    
    public var displayName: String {
        switch self {
        case .plain:
            return "Plain"
        case .block:
            return "Block"
        case .card:
            return "Card"
        }
    }
}

public enum FDataLabelAlignment {
    case left
    case right
}

extension FDataLabelAlignment: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FDataLabelAlignment] = [
        .left,
        .right,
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

/// Data label with 2 types and 18 appearances
///
/// ``FComponentSize``
///
/// ``FHorizontalSizingMode``
///
/// ``FVerticalSizingMode``
/// 
/// ``FDataLabelAlignment``
///
/// ```swift
/// FDataLabel(
///    style: .plain,
///    size: .large,
///    horizontalSizingMode: .hugContents,
///    verticalSizingMode: .hugContents,
///    alignment: .left,
///    value: .int(12),
///    shortenValue: false,
///    label: "Label",
///    icon: "arrow.up.forward",
///    iconColor: .green,
///    valueColor: .primaryAccent,
///    alignment: .left
/// )
///```
public struct FDataLabel: View {
    private let style: FDataLabelStyle
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let verticalSizingMode: FVerticalSizingMode
    private let alignment: FDataLabelAlignment
    
    private let value: FValueType
    private let shortenValue: Bool
    private let valueColor: Color
    
    private let label: String?
    
    private let icon: String?
    private let iconColor: Color?
    
    private let caption: FValueType?
    private let shortenCaption: Bool?
    private let captionColor: Color?
    
    private let width: CGFloat?
    private let height: CGFloat?
    private let backgroundColor: Color?
    
    public init(
        style: FDataLabelStyle,
        size: FComponentSize,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        alignment: FDataLabelAlignment,
        value: FValueType,
        shortenValue: Bool,
        valueColor: Color,
        label: String? = nil,
        icon: String? = nil,
        iconColor: Color? = nil,
        caption: FValueType? = nil,
        shortenCaption: Bool? = nil,
        captionColor: Color? = nil,
        width: CGFloat? = nil,
        height: CGFloat? = nil,
        backgroundColor: Color? = .clear
    ) {
        self.style = style
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.alignment = alignment
        self.value = value
        self.shortenValue = shortenValue
        self.valueColor = valueColor
        self.label = label
        self.icon = icon
        self.iconColor = iconColor
        self.caption = caption
        self.shortenCaption = shortenCaption
        self.captionColor = captionColor
        self.width = width
        self.height = height
        self.backgroundColor = backgroundColor
    }
    
    private func getValue() -> String {
        if shortenValue {
            return value.formattedValue()
        }
        return value.plainValue()
    }
    
    private func getValueFont() -> Font {
        switch size {
        case .extraExtraSmall:
            return .numberS(weight: .semibold)
        case .extraSmall:
            return .numberM(weight: .semibold)
        case .small:
            return .numberL(weight: .semibold)
        case .medium:
            return .numberXL(weight: .semibold)
        case .large:
            return .number2XL(weight: .semibold)
        case .extraLarge:
            return .number3XL(weight: .semibold)
        case .extraExtraLarge:
            return .number4XL(weight: .semibold)
        }
    }
    
    private func getIconFont() -> Font {
        switch size {
        case .extraExtraSmall:
            return .icon2XS(weight: .bold)
        case .extraSmall:
            return .iconXS(weight: .bold)
        case .small:
            return .iconS(weight: .bold)
        case .medium:
            return .iconM(weight: .semibold)
        case .large:
            return .iconL(weight: .bold)
        case .extraLarge:
            return .iconXL(weight: .bold)
        case .extraExtraLarge:
            return .icon2XL(weight: .bold)
        }
    }
    
    private func getLabelFont() -> Font {
        switch size {
        case .extraExtraSmall:
            return .bodyXS(weight: .regular)
        case .extraSmall:
            return .bodyS(weight: .regular)
        case .small:
            return .bodyM(weight: .regular)
        case .medium:
            return .bodyM(weight: .medium)
        case .large:
            return .bodyXL(weight: .regular)
        case .extraLarge:
            return .body2XL(weight: .regular)
        case .extraExtraLarge:
            return .body3XL(weight: .regular)
        }
    }
    
    private func getLabelPadding() -> CGFloat {
        switch size {
        case .extraExtraSmall:
            return .padding4XS
        case .extraSmall:
            return .padding3XS
        case .small:
            return .padding2XS
        case .medium:
            return .paddingXS
        case .large:
            return .paddingS
        case .extraLarge:
            return .paddingM
        case .extraExtraLarge:
            return .paddingL
        }
    }
    
    private func getCaption() -> String {
        guard let caption else {
            return ""
        }
        
        let shouldShorten = shortenCaption ?? false
        
        return shouldShorten ? caption.formattedValue() : caption.plainValue()
    }
    
    private func getCaptionColor() -> Color {
        captionColor ?? valueColor
    }
    
    private func getCaptionPadding() -> CGFloat {
        switch size {
        case .extraExtraSmall:
            return .padding4XS
        case .extraSmall:
            return .padding3XS
        case .small:
            return .padding2XS
        case .medium:
            return .paddingXS
        case .large:
            return .paddingS
        case .extraLarge:
            return .paddingM
        case .extraExtraLarge:
            return .paddingL
        }
    }
    
    private func getHorizontalPaddings() -> CGFloat {
        switch horizontalSizingMode {
        case .fillContainer:
            switch size {
            case .extraExtraSmall, .extraSmall, .small, .medium, .large, .extraLarge, .extraExtraLarge:
                return .paddingNone
            }
        case .hugContents, .fixed:
            switch size {
            case .extraExtraSmall:
                return .padding3XS
            case .extraSmall:
                return .padding2XS
            case .small:
                return .paddingXS
            case .medium:
                return .paddingS
            case .large:
                return .paddingM
            case .extraLarge:
                return .paddingL
            case .extraExtraLarge:
                return .paddingXL
            }
        }
    }
    
    private func getVerticalPaddings() -> CGFloat {
        switch size {
        case .extraExtraSmall:
            return .padding4XS
        case .extraSmall:
            return .padding3XS
        case .small:
            return .padding2XS
        case .medium:
            return .paddingXS
        case .large:
            return .paddingS
        case .extraLarge:
            return .paddingM
        case .extraExtraLarge:
            return .paddingL
        }
    }
    
    private func getCornerRadius() -> CGFloat {
        switch size {
        case .extraExtraSmall:
            return .radius4XS
        case .extraSmall:
            return .radius4XS
        case .small:
            return .radius3XS
        case .medium:
            return .radius2XS
        case .large:
            return .radiusXS
        case .extraLarge:
            return .radiusS
        case .extraExtraLarge:
            return .radiusM
        }
    }

    @ViewBuilder
    private var content: some View {
        switch alignment {
        case .left:
            HStack(alignment: .center, spacing: getLabelPadding()) {
                if horizontalSizingMode == .fillContainer {
                    Spacer()
                }
                
                if let icon, let iconColor {
                    Image(systemName: icon)
                        .font(getIconFont())
                        .foregroundStyle(iconColor)
                }
                
                HStack(alignment: .firstTextBaseline, spacing: getLabelPadding()) {
                    Text("\(getValue())")
                        .font(getValueFont())
                        .foregroundStyle(valueColor)
                        .singleLineLimit()

                    if let label {
                        Text(label)
                            .font(getLabelFont())
                            .foregroundStyle(.secondaryFont)
                            .singleLineLimit()
                    }
                }
                
                if caption != nil {
                    Text(getCaption())
                        .font(getValueFont())
                        .foregroundStyle(getCaptionColor())
                        .singleLineLimit()
                        .paddings(left: getCaptionPadding(), right: 0, top: 0, bottom: 0)
                }
                
                if horizontalSizingMode == .fillContainer {
                    Spacer()
                }
            }
        case .right:
            HStack(alignment: .center, spacing: getLabelPadding()) {
                if horizontalSizingMode == .fillContainer {
                    Spacer()
                }
                
                HStack(alignment: .firstTextBaseline, spacing: getLabelPadding()) {
                    if let label {
                        Text(label)
                            .font(getLabelFont())
                            .foregroundStyle(.secondaryFont)
                            .singleLineLimit()
                    }

                    Text("\(getValue())")
                        .font(getValueFont())
                        .foregroundStyle(valueColor)
                        .singleLineLimit()
                }
                
                if let icon, let iconColor {
                    Image(systemName: icon)
                        .font(getIconFont())
                        .foregroundStyle(iconColor)
                }
                
                if caption != nil {
                    Text(getCaption())
                        .font(getValueFont())
                        .foregroundStyle(getCaptionColor())
                        .singleLineLimit()
                        .paddings(left: getCaptionPadding(), right: 0, top: 0, bottom: 0)
                }
                
                if horizontalSizingMode == .fillContainer {
                    Spacer()
                }
            }
        }
    }

    public var body: some View {
        switch style {
        case .plain:
            if let backgroundColor {
                content
                    .fSizing(horizontalSizingMode: horizontalSizingMode, verticalSizingMode: verticalSizingMode, width: width, height: height)
                    .background(backgroundColor)
            }
        case .block:
            if let backgroundColor {
                content
                    .fSizing(horizontalSizingMode: horizontalSizingMode, verticalSizingMode: verticalSizingMode, width: width, height: height)
                    .asBlock(
                        topPadding: getVerticalPaddings(),
                        leftPadding: getHorizontalPaddings(),
                        rightPadding: getHorizontalPaddings(),
                        bottomPadding: getVerticalPaddings(),
                        cornerRadius: getCornerRadius(),
                        backgroundColor: backgroundColor,
                        strokeColor: .clear,
                        lineWidth: 0
                    )
            }
        case .card:
            if let backgroundColor {
                content
                    .fSizing(horizontalSizingMode: horizontalSizingMode, verticalSizingMode: verticalSizingMode, width: width, height: height)
                    .asCard(
                        topPadding: getVerticalPaddings(),
                        leftPadding: getHorizontalPaddings(),
                        rightPadding: getHorizontalPaddings(),
                        bottomPadding: getVerticalPaddings(),
                        cornerRadius: getCornerRadius(),
                        backgroundColor: backgroundColor,
                        shadowOpacity: 0.1
                    )
            }
        }
    }
}
