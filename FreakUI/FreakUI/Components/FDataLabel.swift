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
    public static var allCases: [FDataLabelStyle] = [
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

public enum FDataLabelSize {
    case large
    case medium
    case small
}

extension FDataLabelSize: CaseIterable {
    public static var allCases: [FDataLabelSize] = [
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

public enum FDataLabelSizingMode {
    case fillContainer
    case hugContents
}

extension FDataLabelSizingMode: CaseIterable {
    public static var allCases: [FDataLabelSizingMode] = [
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

public enum FDataLabelAlignment {
    case left
    case right
}

extension FDataLabelAlignment: CaseIterable {
    public static var allCases: [FDataLabelAlignment] = [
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
/// ``FDataLabelSize``:
/// - plain, block, card
///
/// ``FDataLabelSize``:
/// - large, medium, small
///
/// ``FDataLabelAlignment``:
/// - left, right
///
/// ```swift
/// FDataLabel(
///    value: .int(12),
///    shortenValue: false,
///    size: .large,
///    withLabel: true,
///    label: "Label",
///    icon: "arrow.up.forward",
///    iconColor: .green,
///    valueColor: .primaryAccent,
///    alignment: .left
/// )
///```
public struct FDataLabel: View {
    private let style: FDataLabelStyle
    private let size: FDataLabelSize
    private let sizingMode: FDataLabelSizingMode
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
    
    private let height: CGFloat?
    private let backgroundColor: Color?
    
    public init(
        style: FDataLabelStyle,
        size: FDataLabelSize,
        sizingMode: FDataLabelSizingMode,
        alignment: FDataLabelAlignment,
        value: FValueType,
        shortenValue: Bool,
        valueColor: Color,
        label: String? = nil,
        icon: String? = nil,
        iconColor: Color? = nil,
        caption: FValueType? = nil,
        shortenCaptoion: Bool? = nil,
        captionColor: Color? = nil,
        height: CGFloat? = nil,
        backgroundColor: Color? = .clear
    ) {
        self.style = style
        self.size = size
        self.sizingMode = sizingMode
        self.alignment = alignment
        self.value = value
        self.shortenValue = shortenValue
        self.valueColor = valueColor
        self.label = label
        self.icon = icon
        self.iconColor = iconColor
        self.caption = caption
        self.shortenCaption = shortenCaptoion
        self.captionColor = captionColor
        self.height = height
        self.backgroundColor = backgroundColor
    }
    
    /// Defines an appropriate value type for value based on ``FValueType``
    /// - Returns: ``String``
    private func getValue() -> String {
        if shortenValue {
            return value.formattedValue()
        }
        return value.plainValue()
    }
    
    /// Defines the value font size based on ``FDataLabelSize``
    /// - Returns: ``Font``
    private func getValueFont() -> Font {
        switch size {
        case .small:
            return .numberMD
        case .medium:
            return .numberLG
        case .large:
            return .numberXL
        }
    }
    
    /// Defines the icon font size based on ``FDataLabelSize``
    /// - Returns: ``Font``
    private func getIconFont() -> Font {
        switch size {
        case .small:
            return .titleXS
        case .medium:
            return .titleMD
        case .large:
            return .titleLG
        }
    }
    
    /// Defines the label font size based on ``FDataLabelSize``
    /// - Returns: ``Font``
    private func getLabelFont() -> Font {
        switch size {
        case .small:
            return .bodyMD
        case .medium:
            return .bodyLG
        case .large:
            return .bodyXXL
        }
    }
    
    /// Defines the padding size between the icon, value and label based on ``FDataLabelSize``
    /// - Returns: ``CGFloat``
    private func getLabelPadding() -> CGFloat {
        switch size {
        case .large:
            return .paddingXS
        case .medium:
            return .padding2XS
        case .small:
            return .padding3XS
        }
    }
    
    /// Defines an appropriate value type for caption based on ``FValueType``
    /// - Returns: ``String``
    private func getCaption() -> String {
        guard let caption else {
            return ""
        }
        
        let shouldShorten = shortenCaption ?? false
        
        return shouldShorten ? caption.formattedValue() : caption.plainValue()
    }
    
    /// Returns ``valueColor`` for ``captionColor`` if other is not specified
    /// - Returns: ``Color``
    private func getCaptionColor() -> Color {
        captionColor ?? valueColor
    }
    
    /// Defines the padding size between the label and caption based on ``FDataLabelSize``
    /// - Returns: ``CGFloat``
    private func getCaptionPadding() -> CGFloat {
        switch size {
        case .large:
            return .paddingXS
        case .medium:
            return .padding2XS
        case .small:
            return .padding4XS
        }
    }
    
    /// Defines the horizontal padding size for ``.card`` and ``.block`` styles of ``FDataLabelStyle`` based on ``FDataLabelSize``, always ``0`` for ``.fillContainer`` option of ``FDataLabelSizingMode``
    /// - Returns: ``CGFloat``
    private func getHorizontalPaddings() -> CGFloat {
        switch sizingMode {
        case .fillContainer:
            switch size {
            case .large:
                return .paddingNone
            case .medium:
                return .paddingNone
            case .small:
                return .paddingNone
            }
        case .hugContents:
            switch size {
            case .large:
                return .paddingM
            case .medium:
                return .paddingS
            case .small:
                return .paddingXS
            }
        }
    }
    
    /// Defines the vertical padding size for ``.card`` and ``.block`` styles of ``FDataLabelStyle`` based on ``FDataLabelSize``
    /// - Returns: ``CGFloat``
    private func getVerticalPaddings() -> CGFloat {
        switch size {
        case .large:
            return .paddingXS
        case .medium:
            return .padding2XS
        case .small:
            return .padding3XS
        }
    }
    
    /// Defines the corner radius for ``.card`` and ``.block`` styles of ``FDataLabelStyle`` based on ``FDataLabelSize``
    /// - Returns: ``CGFloat``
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
    private var content: some View {
        switch alignment {
        case .left:
            HStack(alignment: .center, spacing: getLabelPadding()) {
                if sizingMode == .fillContainer {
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
                
                if sizingMode == .fillContainer {
                    Spacer()
                }
            }
        case .right:
            HStack(alignment: .center, spacing: getLabelPadding()) {
                if sizingMode == .fillContainer {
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
                
                if sizingMode == .fillContainer {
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
                    .frame(height: height)
                    .background(backgroundColor)
            }
        case .block:
            if let backgroundColor {
                content
                    .frame(height: height)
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
                    .frame(height: height)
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
