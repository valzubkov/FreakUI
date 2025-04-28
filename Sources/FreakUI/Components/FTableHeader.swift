//
//  FTableHeader.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 23.03.2025.
//

import SwiftUI

public enum FTableHeaderType {
    case plain
    case withAction
}

extension FTableHeaderType: CaseIterable {
    public static var allCases: [FTableHeaderType] = [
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

public enum FTableHeaderStyle {
    case plain
    case card
}

extension FTableHeaderStyle: CaseIterable {
    public static var allCases: [FTableHeaderStyle] = [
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

public enum FTableHeaderSize {
    case large
    case medium
    case small
    case extraSmall
}

extension FTableHeaderSize: CaseIterable {
    public static var allCases: [FTableHeaderSize] = [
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

public enum FTableHeaderAlignment {
    case left
    case center
    case right
    case balanced
}

extension FTableHeaderAlignment: CaseIterable {
    public static var allCases: [FTableHeaderAlignment] = [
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

public enum FTableHeaderSizingMode {
    case fillContainer
    case hugContents
    case fixedWidth
}

extension FTableHeaderSizingMode: CaseIterable {
    public static var allCases: [FTableHeaderSizingMode] = [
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
/// ``FTableHeaderType``:
/// - plain, withAction
///
/// ``FTableHeaderStyle``:
/// - plain, card
///
/// ``FTableHeaderSize``:
/// - large, medium, small
///
/// ``FTableHeaderAlignment``:
/// - left, center, right, balanced
///
/// ``FTableHeaderSizingMode``:
/// - fillContainer, hugContents, fixedWidth
///
///
/// > Note:
/// ``FTableHeader`` can have an action. In that case, choose the intializer with ``action`` option.
///
/// ```swift
/// FTableHeader(
///    type: .plain,
///    style: .card,
///    size: .large,
///    alignment: .balanced,
///    sizingMode: .fixedWidth,
///    label: .double(15.5),
///    shortenLabel: false,
///    labelColor: .primaryAccent,
///    icon: "arrow.up.forward",
///    iconColor: .primaryGreen,
///    width: 120,
///    height: 40,
///    backgroundColor: .secondaryBackground
/// )
///```
///
///```swift
/// FTableHeader(
///    type: .withAction,
///    style: .card,
///    size: .medium,
///    alignment: .left,
///    sizingMode: .fillContainer,
///    label: .string(date),
///    shortenLabel: false,
///    labelColor: .primaryFont,
///    icon: "arrow.up.forward",
///    iconColor: .primaryGreen,
///    height: 40,
///    backgroundColor: .secondaryBackground,
///    action: {
///        //
///    },
///    isDisabled: false
/// )
///```
public struct FTableHeader: View {
    private let type: FTableHeaderType
    private let style: FTableHeaderStyle
    private let size: FTableHeaderSize
    private let alignment: FTableHeaderAlignment
    private let sizingMode: FTableHeaderSizingMode
    
    private let label: FValueType
    private let shortenLabel: Bool
    private let labelColor: Color
    
    private let icon: String?
    private let iconColor: Color?
    
    private let width: CGFloat?
    private let height: CGFloat?
    private let backgroundColor: Color
    
    private let action: (() -> Void)?
    private let isDisabled: Bool?
    
    /// For ``withAction`` type of ``FTableHeaderType``
    public init(
        type: FTableHeaderType,
        style: FTableHeaderStyle,
        size: FTableHeaderSize,
        alignment: FTableHeaderAlignment,
        sizingMode: FTableHeaderSizingMode,
        label: FValueType,
        shortenLabel: Bool,
        labelColor: Color,
        icon: String? = nil,
        iconColor: Color? = nil,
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
        self.label = label
        self.shortenLabel = shortenLabel
        self.labelColor = labelColor
        self.icon = icon
        self.iconColor = iconColor
        self.width = width
        self.height = height
        self.backgroundColor = backgroundColor
        self.action = action
        self.isDisabled = isDisabled
    }
    
    /// For ``plain`` type of ``FTableHeaderType``
    public init(
        type: FTableHeaderType,
        style: FTableHeaderStyle,
        size: FTableHeaderSize,
        alignment: FTableHeaderAlignment,
        sizingMode: FTableHeaderSizingMode,
        label: FValueType,
        shortenLabel: Bool,
        labelColor: Color,
        icon: String? = nil,
        iconColor: Color? = nil,
        width: CGFloat? = nil,
        height: CGFloat? = nil,
        backgroundColor: Color
    ) {
        self.type = type
        self.style = style
        self.size = size
        self.alignment = alignment
        self.sizingMode = sizingMode
        self.label = label
        self.shortenLabel = shortenLabel
        self.labelColor = labelColor
        self.icon = icon
        self.iconColor = iconColor
        self.width = width
        self.height = height
        self.backgroundColor = backgroundColor
        self.action = nil
        self.isDisabled = nil
    }
    
    /// Defines an appropriate value type for value based on ``FValueType``
    /// - Returns: ``String``
    private func getLabel() -> String {
        if shortenLabel {
            return label.formattedValue()
        }
        return label.plainValue()
    }
    
    /// Defines the value font size based on ``FTableHeaderSize``
    /// - Returns: ``Font``
    private func getLabelFont() -> Font {
        switch size {
        case .extraSmall:
            return .bodySM
        case .small:
            return .bodyMD
        case .medium:
            return .bodyLG
        case .large:
            return .bodyXL
        }
    }
    
    /// Defines the icon size based on ``FTableHeaderSize``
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
        iconColor ?? labelColor
    }
    
    /// Defines the padding size between value and icon based on ``FTableHeaderSize``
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
    
    /// Defines the horizontal padding size based on ``FTableHeaderSize``
    /// - Returns: ``CGFloat``
    private func getHorizontalPadding() -> CGFloat {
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
    
    /// Defines the corner radius of ``FTableHeader`` for ``.card`` style option of ``FTableHeaderStyle`` based on ``FTableHeaderSize``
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
    
    /// Defines the content alignment of the table header based on ``FTableHeaderAlignment`` for ``.fillContainer`` and ``.fixedWidth`` options of ``FTableHeaderSizingMode``
    @ViewBuilder
    private var headerContentForFixedWidthAndFillContainer: some View {
        switch alignment {
        case .left:
            HStack {
                HStack(spacing: getValuePaddings()) {
                    Text(getLabel())
                        .font(getLabelFont())
                        .foregroundStyle(labelColor)
                        .singleLineLimit()
                    if let icon {
                        Image(systemName: icon)
                            .font(getIconFont())
                            .foregroundStyle(getIconColor())
                    }
                }
                .paddings(left: getHorizontalPadding(), right: getHorizontalPadding(), top: 0, bottom: 0)
                
                Spacer()
            }
        case .center:
            HStack {
                Spacer()
                
                HStack(spacing: getValuePaddings()) {
                    if let icon {
                        Image(systemName: icon)
                            .font(getIconFont())
                            .foregroundStyle(getIconColor())
                    }
                    Text(getLabel())
                        .font(getLabelFont())
                        .foregroundStyle(labelColor)
                        .singleLineLimit()
                }
                .paddings(left: getHorizontalPadding(), right: getHorizontalPadding(), top: 0, bottom: 0)

                Spacer()
            }
        case .right:
            HStack {
                Spacer()
                
                HStack(spacing: getValuePaddings()) {
                    if let icon {
                        Image(systemName: icon)
                            .font(getIconFont())
                            .foregroundStyle(getIconColor())
                    }
                    Text(getLabel())
                        .font(getLabelFont())
                        .foregroundStyle(labelColor)
                        .singleLineLimit()
                }
                .paddings(left: getHorizontalPadding(), right: getHorizontalPadding(), top: 0, bottom: 0)
            }
        case .balanced:
            HStack {
                HStack(spacing: 0) {
                    Text(getLabel())
                        .font(getLabelFont())
                        .foregroundStyle(labelColor)
                        .singleLineLimit()
                    
                    Spacer()
                    
                    if let icon {
                        Image(systemName: icon)
                            .font(getIconFont())
                            .foregroundStyle(getIconColor())
                    }
                }
                .paddings(left: getHorizontalPadding(), right: getHorizontalPadding(), top: 0, bottom: 0)
            }
        }
    }
    
    /// Defines the content alignment of the table cell  for ``.hugContents`` option of ``FTableHeaderSizingMode``
    @ViewBuilder
    private var headerContentForHugContents: some View {
        HStack {
            HStack(spacing: getValuePaddings()) {
                Text(getLabel())
                    .font(getLabelFont())
                    .foregroundStyle(labelColor)
                    .singleLineLimit()
                if let icon {
                    Image(systemName: icon)
                        .font(getIconFont())
                        .foregroundStyle(getIconColor())
                }
            }
            .paddings(left: getHorizontalPadding(), right: getHorizontalPadding(), top: 0, bottom: 0)
        }
    }
    
    @ViewBuilder
    private var headerContent: some View {
        switch sizingMode {
        case .fillContainer, .fixedWidth:
            headerContentForFixedWidthAndFillContainer
        case .hugContents:
            headerContentForHugContents
        }
    }
    
    public var body: some View {
        if type == .withAction {
            Button {
                action?()
            } label: {
                headerContent
                    .frame(width: width, height: height)
                    .background(backgroundColor)
                    .cornerRadius(getCornerRadius())
            }
        } else {
            headerContent
                .frame(width: width, height: height)
                .background(backgroundColor)
                .cornerRadius(getCornerRadius())
        }
    }
}
