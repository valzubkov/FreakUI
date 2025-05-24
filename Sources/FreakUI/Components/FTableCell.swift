//
//  FTableCell.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 23.03.2025.
//

import SwiftUI

public enum FTableCellType {
    case plain
    case withAction
}

extension FTableCellType: CaseIterable {
    public static var allCases: [FTableCellType] = [
        .plain,
        .withAction
    ]
    
    public var displayName: String {
        switch self {
        case .plain:
            return "Plain"
        case .withAction:
            return "With Action"
        }
    }
}

public enum FTableCellStyle {
    case plain
    case card
}

extension FTableCellStyle: CaseIterable {
    public static var allCases: [FTableCellStyle] = [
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

public enum FTableCellSize {
    case large
    case medium
    case small
    case extraSmall
}

extension FTableCellSize: CaseIterable {
    public static var allCases: [FTableCellSize] = [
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

public enum FTableCellAlignment {
    case left
    case center
    case right
    case balanced
}

extension FTableCellAlignment: CaseIterable {
    public static var allCases: [FTableCellAlignment] = [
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

public enum FTableCellSizingMode {
    case fillContainer
    case hugContents
    case fixedWidth
}

extension FTableCellSizingMode: CaseIterable {
    public static var allCases: [FTableCellSizingMode] = [
        .hugContents,
        .fillContainer,
        .fixedWidth
    ]
    
    public var displayName: String {
        switch self {
        case .hugContents:
            return "Hug"
        case .fillContainer:
            return "Fill"
        case .fixedWidth:
            return "Fixed"
        }
    }
}

/// Table with 2 types and XX appearances
///
/// ``FTableCellType``:
/// - plain, withAction
///
/// ``FTableCellStyle``:
/// - plain, card
///
/// ``FTableCellSize``:
/// - large, medium, small
///
/// ``FTableCellAlignment``:
/// - left, center, right, balanced
///
/// ``FTableCellSizingMode``:
/// - fillContainer, hugContents, fixedWidth
///
///
/// > Note:
/// ``FTableCell`` can have an action. In that case, choose the intializer with ``action`` option.
///
/// ```swift
/// FTableCell(
///    type: .plain,
///    style: .card,
///    size: .large,
///    alignment: .balanced,
///    sizingMode: .fixedWidth,
///    value: .double(15.5),
///    shortenValue: false,
///    valueColor: .primaryAccent,
///    icon: "arrow.up.forward",
///    iconColor: .primaryGreen,
///    label: .string("kg"),
///    shortenLabel: false,
///    labelColor: .secondaryFont,
///    width: 120,
///    height: 40,
///    backgroundColor: .secondaryBackground
/// )
///```
///
///```swift
/// FTableCell(
///    type: .withAction,
///    style: .card,
///    size: .medium,
///    alignment: .left,
///    sizingMode: .fillContainer,
///    value: .string(date),
///    shortenValue: false,
///    valueColor: .primaryFont,
///    icon: "arrow.up.forward",
///    iconColor: .primaryGreen,
///    label: .string("Date"),
///    shortenLabel: false,
///    labelColor: .secondaryFont,
///    height: 40,
///    backgroundColor: .secondaryBackground,
///    action: {
///        //
///    },
///    isDisabled: false
/// )
///```
public struct FTableCell: View {
    private let type: FTableCellType
    private let style: FTableCellStyle
    private let size: FTableCellSize
    private let alignment: FTableCellAlignment
    private let sizingMode: FTableCellSizingMode
    
    private let value: FValueType
    private let shortenValue: Bool
    private let valueColor: Color
    
    private let icon: String?
    private let iconColor: Color?
    
    private let label: FValueType?
    private let shortenLabel: Bool?
    private let labelColor: Color?
    
    private let width: CGFloat?
    private let height: CGFloat?
    private let backgroundColor: Color
    
    private let action: (() -> Void)?
    private let isDisabled: Bool?
    
    /// For ``withAction`` type of ``FTableCellType``
    public init(
        type: FTableCellType,
        style: FTableCellStyle,
        size: FTableCellSize,
        alignment: FTableCellAlignment,
        sizingMode: FTableCellSizingMode,
        value: FValueType,
        shortenValue: Bool,
        valueColor: Color,
        icon: String? = nil,
        iconColor: Color? = nil,
        label: FValueType? = nil,
        shortenLabel: Bool? = nil,
        labelColor: Color? = nil,
        width: CGFloat? = nil,
        height: CGFloat? = nil,
        backgroundColor: Color,
        action: @escaping () -> Void,
        isDisabled: Bool?
    ) {
        self.type = type
        self.style = style
        self.size = size
        self.alignment = alignment
        self.sizingMode = sizingMode
        self.value = value
        self.shortenValue = shortenValue
        self.valueColor = valueColor
        self.icon = icon
        self.iconColor = iconColor
        self.label = label
        self.shortenLabel = shortenLabel
        self.labelColor = labelColor
        self.width = width
        self.height = height
        self.backgroundColor = backgroundColor
        self.action = action
        self.isDisabled = isDisabled
    }
    
    /// For ``plain`` type of ``FTableCellType``
    public init(
        type: FTableCellType,
        style: FTableCellStyle,
        size: FTableCellSize,
        alignment: FTableCellAlignment,
        sizingMode: FTableCellSizingMode,
        value: FValueType,
        shortenValue: Bool,
        valueColor: Color,
        icon: String? = nil,
        iconColor: Color? = nil,
        label: FValueType? = nil,
        shortenLabel: Bool? = nil,
        labelColor: Color? = nil,
        width: CGFloat? = nil,
        height: CGFloat? = nil,
        backgroundColor: Color
    ) {
        self.type = type
        self.style = style
        self.size = size
        self.alignment = alignment
        self.sizingMode = sizingMode
        self.value = value
        self.shortenValue = shortenValue
        self.valueColor = valueColor
        self.icon = icon
        self.iconColor = iconColor
        self.label = label
        self.shortenLabel = shortenLabel
        self.labelColor = labelColor
        self.width = width
        self.height = height
        self.backgroundColor = backgroundColor
        self.action = nil
        self.isDisabled = nil
    }
    
    /// Defines an appropriate value type for value based on ``FValueType``
    /// - Returns: ``String``
    private func getValue() -> String {
        if shortenValue {
            return value.formattedValue()
        }
        return value.plainValue()
    }
    
    /// Defines the value font size based on ``FTableCellSize``
    /// - Returns: ``Font``
    private func getValueFont() -> Font {
        switch size {
        case .extraSmall:
            return .bodySM
        case .small:
            return .bodySM
        case .medium:
            return .bodyMD
        case .large:
            return .bodyLG
        }
    }
    
    /// Defines an appropriate value type for value based on ``FValueType``
    /// - Returns: ``String``
    private func getLabel() -> String {
        guard let label else {
            return ""
        }
        
        let shouldShorten = shortenLabel ?? false
        
        return shouldShorten ? label.formattedValue() : label.plainValue()
    }
    
    /// Defines the label font size based on ``FTableCellSize``
    /// - Returns: ``Font``
    private func getLabelFont() -> Font {
        switch size {
        case .extraSmall:
            return .bodySM
        case .small:
            return .bodySM
        case .medium:
            return .bodyMD
        case .large:
            return .bodyLG
        }
    }
    
    /// Returns ``valueColor`` for ``labelColor`` if other is not specified
    /// - Returns: ``Color``
    private func getLabelColor() -> Color {
        labelColor ?? valueColor
    }
    
    /// Defines the icon size based on ``FTableCellSize``
    /// - Returns: ``Font``
    private func getIconFont() -> Font {
        switch size {
        case .extraSmall:
            return .bodySM
        case .small:
            return .bodySM
        case .medium:
            return .bodyMD
        case .large:
            return .bodyLG
        }
    }
    
    /// Returns ``valueColor`` for ``iconColor`` if other is not specified
    /// - Returns: ``Color``
    private func getIconColor() -> Color {
        iconColor ?? valueColor
    }
    
    /// Defines the padding size between value and label based on ``FTableCellSize``
    /// - Returns: ``CGFloat``
    private func getValuePaddings() -> CGFloat {
        switch alignment {
        case .left, .center, .right:
            switch size {
            case .large:
                return .paddingXS
            case .medium:
                return .padding2XS
            case .small:
                return .padding3XS
            case .extraSmall:
                return .padding4XS
            }
        case .balanced:
            return .paddingNone
        }
    }
    
    /// Defines the horizontal padding size based on ``FTableCellSize``
    /// - Returns: ``CGFloat``
    private func getHorizontalPaddings() -> CGFloat {
        switch size {
        case .large:
            return .paddingM
        case .medium:
            return .paddingS
        case .small:
            return .paddingXS
        case .extraSmall:
            return .padding2XS
        }
    }
    
    /// Defines the corner radius of ``FTableCell`` for ``.card`` style option of ``FTableCellStyle`` based on ``FTableCellSize``
    /// - Returns: ``CGFloat``
    private func getCornerRadius() -> CGFloat {
        switch style {
        case .plain:
            switch size {
            case .large:
                return .radiusNone
            case .medium:
                return .radiusNone
            case .small:
                return .radiusNone
            case .extraSmall:
                return .radiusNone
            }
        case .card:
            switch size {
            case .large:
                return .radiusXS
            case .medium:
                return .radius2XS
            case .small:
                return .radius3XS
            case .extraSmall:
                return .radius4XS
            }
        }
    }
    
    /// Main cell content
    @ViewBuilder
    private var contentStack: some View {
        HStack(spacing: getValuePaddings()) {
            Text(getValue())
                .font(getValueFont())
                .foregroundStyle(valueColor)
                .singleLineLimit()
            Text(getLabel())
                .font(getLabelFont())
                .foregroundStyle(getLabelColor())
                .singleLineLimit()
        }
    }
    
    @ViewBuilder
    private func balancedContentStack(width: CGFloat) -> some View {
        HStack {
            Text(getValue())
                .font(getValueFont())
                .foregroundStyle(valueColor)
                .lineLimit(1)
                .frame(maxWidth: width / 2, alignment: .leading)
            
            Text(getLabel())
                .font(getLabelFont())
                .foregroundStyle(getLabelColor())
                .lineLimit(1)
                .frame(maxWidth: width / 2, alignment: .trailing)
        }
        .padding(.horizontal, getHorizontalPaddings())
    }
    
    @ViewBuilder
    private var cellContentForFixedWidthAndFillContainer: some View {
        GeometryReader { geometry in
            let availableWidth = geometry.size.width
            
            HStack(spacing: getValuePaddings()) {
                if let icon {
                    Image(systemName: icon)
                        .font(getIconFont())
                        .foregroundStyle(getIconColor())
                }
                
                switch alignment {
                case .left:
                    contentStack
                        .padding(.leading, getHorizontalPaddings())
                        .frame(width: availableWidth, alignment: .leading)
                    
                case .center:
                    contentStack
                        .padding(.horizontal, getHorizontalPaddings())
                        .frame(width: availableWidth, alignment: .center)
                    
                case .right:
                    contentStack
                        .padding(.trailing, getHorizontalPaddings())
                        .frame(width: availableWidth, alignment: .trailing)
                    
                case .balanced:
                    balancedContentStack(width: availableWidth)
                }
            }
        }
    }
    
    /// Defines the content alignment of the table cell based on ``FTableCellAlignment`` for ``.fillContainer`` and ``.fixedWidth`` options of ``FTableCellSizingMode``
//    @ViewBuilder
//    private var cellContentForFixedWidthAndFillContainer: some View {
//        switch alignment {
//        case .left:
//            HStack {
//                HStack(spacing: getValuePaddings()) {
//                    if let icon {
//                        Image(systemName: icon)
//                            .font(getIconFont())
//                            .foregroundStyle(getIconColor())
//                    }
//                    Text(getValue())
//                        .font(getValueFont())
//                        .foregroundStyle(valueColor)
//                        .singleLineLimit()
//                    Text(getLabel())
//                        .font(getLabelFont())
//                        .foregroundStyle(getLabelColor())
//                        .singleLineLimit()
//                }
//                .paddings(left: getHorizontalPaddings(), right: getHorizontalPaddings(), top: 0, bottom: 0)
//                
//                Spacer()
//            }
//        case .center:
//            HStack {
//                Spacer()
//                
//                HStack(spacing: getValuePaddings()) {
//                    if let icon {
//                        Image(systemName: icon)
//                            .font(getIconFont())
//                            .foregroundStyle(getIconColor())
//                    }
//                    Text(getValue())
//                        .font(getValueFont())
//                        .foregroundStyle(valueColor)
//                        .singleLineLimit()
//                    Text(getLabel())
//                        .font(getLabelFont())
//                        .foregroundStyle(getLabelColor())
//                        .singleLineLimit()
//                }
//                .paddings(left: getHorizontalPaddings(), right: getHorizontalPaddings(), top: 0, bottom: 0)
//
//                Spacer()
//            }
//        case .right:
//            HStack {
//                Spacer()
//                
//                HStack(spacing: getValuePaddings()) {
//                    if let icon {
//                        Image(systemName: icon)
//                            .font(getIconFont())
//                            .foregroundStyle(getIconColor())
//                    }
//                    Text(getValue())
//                        .font(getValueFont())
//                        .foregroundStyle(valueColor)
//                        .singleLineLimit()
//                    Text(getLabel())
//                        .font(getLabelFont())
//                        .foregroundStyle(getLabelColor())
//                        .singleLineLimit()
//                }
//                .paddings(left: getHorizontalPaddings(), right: getHorizontalPaddings(), top: 0, bottom: 0)
//            }
//        case .balanced:
//            HStack {
//                HStack(spacing: 0) {
//                    Text(getValue())
//                        .font(getValueFont())
//                        .foregroundStyle(valueColor)
//                        .singleLineLimit()
//                    
//                    Spacer()
//                    
//                    Text(getLabel())
//                        .font(getLabelFont())
//                        .foregroundStyle(getLabelColor())
//                        .singleLineLimit()
//                }
//                .paddings(left: getHorizontalPaddings(), right: getHorizontalPaddings(), top: 0, bottom: 0)
//            }
//        }
//    }
    
    /// Defines the content alignment of the table cell  for ``.hugContents`` option of ``FTableCellSizingMode``
    @ViewBuilder
    private var cellContentForHugContents: some View {
        HStack {
            HStack(spacing: getValuePaddings()) {
                if let icon {
                    Image(systemName: icon)
                        .font(getIconFont())
                        .foregroundStyle(getIconColor())
                }
                Text(getValue())
                    .font(getValueFont())
                    .foregroundStyle(valueColor)
                    .singleLineLimit()
                Text(getLabel())
                    .font(getLabelFont())
                    .foregroundStyle(getLabelColor())
                    .singleLineLimit()
            }
            .paddings(left: getHorizontalPaddings(), right: getHorizontalPaddings(), top: 0, bottom: 0)
        }
    }
    
    @ViewBuilder
    private var cellContent: some View {
        switch sizingMode {
        case .fillContainer, .fixedWidth:
            cellContentForFixedWidthAndFillContainer
        case .hugContents:
            cellContentForHugContents
        }
    }
    
    public var body: some View {
        if type == .withAction {
            Button {
                action?()
            } label: {
                cellContent
                    .frame(width: width, height: height)
                    .background(backgroundColor)
                    .cornerRadius(getCornerRadius())
            }
        } else {
            cellContent
                .frame(width: width, height: height)
                .background(backgroundColor)
                .cornerRadius(getCornerRadius())
        }
    }
}
