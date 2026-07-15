//
//  FDataRow.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 29.03.2025.
//

import SwiftUI

public enum FDataRowStyle {
    case plain
    case card
}

extension FDataRowStyle: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FDataRowStyle] = [
        .plain,
        .card
    ]
    
    public var displayName: String {
        switch self {
        case .plain:
            return "Plain"
        case .card:
            return "Card"
        }
    }
}

public enum FDataRowSize {
    case large
    case medium
    case small
    case extraSmall
}

extension FDataRowSize: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FDataRowSize] = [
        .large,
        .medium,
        .small,
        .extraSmall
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
        }
    }
}

public enum FDataRowSizingMode {
    case fillContainer
    case hugContents
}

extension FDataRowSizingMode: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FDataRowSizingMode] = [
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

public struct FDataRow: View {
    private let style: FDataRowStyle
    private let size: FDataRowSize
    private let sizingMode: FDataRowSizingMode
    private let label: FValueType
    private let shortenLabel: Bool
    private let labelColor: Color
    private let value: FValueType
    private let shortenValue: Bool
    private let valueColor: Color
    private let caption: String?
    private let captionColor: Color?
    private let backgroundColor: Color
    
    public init(
        style: FDataRowStyle,
        size: FDataRowSize,
        sizingMode: FDataRowSizingMode,
        label: FValueType,
        shortenLabel: Bool,
        labelColor: Color,
        value: FValueType,
        shortenValue: Bool,
        valueColor: Color,
        caption: String? = nil,
        captionColor: Color? = nil,
        backgroundColor: Color
    ) {
        self.style = style
        self.size = size
        self.sizingMode = sizingMode
        self.label = label
        self.shortenLabel = shortenLabel
        self.labelColor = labelColor
        self.value = value
        self.shortenValue = shortenValue
        self.valueColor = valueColor
        self.caption = caption
        self.captionColor = captionColor
        self.backgroundColor = backgroundColor
    }
    
    private func getLabel() -> String {
        if shortenLabel {
            return label.formattedValue()
        }
        return label.plainValue()
    }
    
    private func getLabelFont() -> Font {
        switch size {
        case .extraSmall:
            return .bodyS(weight: .regular)
        case .small:
            return .bodyM(weight: .regular)
        case .medium:
            return .bodyM(weight: .medium)
        case .large:
            return .bodyL(weight: .medium)
        }
    }
    
    private func getValue() -> String {
        if shortenValue {
            return value.formattedValue()
        }
        return value.plainValue()
    }
    
    private func getValueFont() -> Font {
        switch size {
        case .extraSmall:
            return .bodyS(weight: .regular)
        case .small:
            return .bodyM(weight: .regular)
        case .medium:
            return .bodyM(weight: .medium)
        case .large:
            return .bodyL(weight: .medium)
        }
    }
    
    private func getCaptionFont() -> Font {
        switch size {
        case .extraSmall:
            return .bodyS(weight: .regular)
        case .small:
            return .bodyM(weight: .regular)
        case .medium:
            return .bodyM(weight: .medium)
        case .large:
            return .bodyL(weight: .medium)
        }
    }
    
    private func getLabelPadding() -> CGFloat {
        switch sizingMode {
        case .fillContainer:
            switch size {
            case .extraSmall:
                return .paddingNone
            case .small:
                return .paddingNone
            case .medium:
                return .paddingNone
            case .large:
                return .paddingNone
            }
        case .hugContents:
            switch size {
            case .extraSmall:
                return .paddingXS
            case .small:
                return .paddingS
            case .medium:
                return .paddingM
            case .large:
                return .paddingL
            }
        }
    }
    
    private func getCaptionPadding() -> CGFloat {
        switch size {
        case .extraSmall:
            return .padding4XS
        case .small:
            return .padding3XS
        case .medium:
            return .padding2XS
        case .large:
            return .paddingXS
        }
    }
    
    private func getVerticalPadding() -> CGFloat {
        switch style {
        case .plain:
            switch size {
            case .extraSmall:
                return .paddingNone
            case .small:
                return .paddingNone
            case .medium:
                return .paddingNone
            case .large:
                return .paddingNone
            }
        case .card:
            switch size {
            case .extraSmall:
                return .padding4XS
            case .small:
                return .padding3XS
            case .medium:
                return .padding2XS
            case .large:
                return .paddingXS
            }
        }
    }
    
    private func getHorizontalPadding() -> CGFloat {
        switch style {
        case .plain:
            switch size {
            case .extraSmall:
                return .paddingNone
            case .small:
                return .paddingNone
            case .medium:
                return .paddingNone
            case .large:
                return .paddingNone
            }
        case .card:
            switch size {
            case .extraSmall:
                return .padding4XS
            case .small:
                return .padding3XS
            case .medium:
                return .padding2XS
            case .large:
                return .paddingXS
            }
        }
    }
    
    private func getCornerRadius() -> CGFloat {
        switch size {
        case .extraSmall:
            return .radius4XS
        case .small:
            return .radius3XS
        case .medium:
            return .radius2XS
        case .large:
            return .radiusXS
        }
    }
    
    @ViewBuilder
    private var rowContent: some View {
        HStack(alignment: .firstTextBaseline, spacing: getLabelPadding()) {
            Text(getLabel())
                .font(getLabelFont())
                .foregroundStyle(labelColor)
            
            if sizingMode == .fillContainer {
                Spacer()
            }
            
            HStack(alignment: .firstTextBaseline, spacing: getCaptionPadding()) {
                Text(getValue())
                    .font(getValueFont())
                    .foregroundStyle(valueColor)
                
                if let caption, let captionColor {
                    Text(caption)
                        .font(getCaptionFont())
                        .foregroundStyle(captionColor)
                }
            }
        }
    }
    
    public var body: some View {
        VStack {
            rowContent
                .paddings(
                    left: getHorizontalPadding(),
                    right: getHorizontalPadding(),
                    top: getVerticalPadding(),
                    bottom: getVerticalPadding()
                )
        }
        .background(backgroundColor)
        .cornerRadius(getCornerRadius())
    }
}
