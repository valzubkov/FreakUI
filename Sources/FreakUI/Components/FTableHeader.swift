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
    nonisolated(unsafe) public static var allCases: [FTableHeaderType] = [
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
    nonisolated(unsafe) public static var allCases: [FTableHeaderStyle] = [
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
    nonisolated(unsafe) public static var allCases: [FTableHeaderSize] = [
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
    nonisolated(unsafe) public static var allCases: [FTableHeaderAlignment] = [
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
    nonisolated(unsafe) public static var allCases: [FTableHeaderSizingMode] = [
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
/// ``FTableHeaderType``
///
/// ``FTableHeaderStyle``
///
/// ``FTableHeaderSize``
///
/// ``FTableHeaderAlignment``
///
/// ``FTableHeaderSizingMode``
///
/// > Note:
/// `FTableHeader` can have an action. In that case, choose the intializer with `action` option.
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
    
    /// For `withAction` type of `FTableHeaderType`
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
    
    /// For `plain` type of `FTableHeaderType`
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
    
    private func getIconFont() -> Font {
        switch size {
        case .extraSmall:
            return .icon3XS(weight: .regular)
        case .small:
            return .icon3XS(weight: .regular)
        case .medium:
            return .icon2XS(weight: .regular)
        case .large:
            return .icon2XS(weight: .medium)
        }
    }
    
    private func getIconColor() -> Color {
        iconColor ?? labelColor
    }
    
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
    
    @ViewBuilder
    private var contentStack: some View {
        HStack(spacing: getValuePaddings()) {
            Text(getLabel())
                .font(getLabelFont())
                .foregroundStyle(labelColor)
                .lineLimit(1)
            if let icon {
                Image(systemName: icon)
                    .font(getIconFont())
                    .foregroundStyle(getIconColor())
            }
        }
    }
    
    @ViewBuilder
    private func balancedContentStack(width: CGFloat) -> some View {
        HStack {
            Text(getLabel())
                .font(getLabelFont())
                .foregroundStyle(labelColor)
                .lineLimit(1)
                .frame(maxWidth: width / 2, alignment: .leading)
            
            if let icon {
                Image(systemName: icon)
                    .font(getIconFont())
                    .foregroundStyle(getIconColor())
                    .frame(maxWidth: width / 2, alignment: .trailing)
            }
        }
        .padding(.horizontal, getHorizontalPadding())
    }
    
    @ViewBuilder
    private var headerContentForFixedWidthAndFillContainer: some View {
        GeometryReader { geometry in
            let availableWidth = geometry.size.width
            
            VStack(spacing: 0) {
                Spacer(minLength: 0)
                HStack(spacing: getValuePaddings()) {
                    switch alignment {
                    case .left:
                        contentStack
                            .padding(.leading, getHorizontalPadding())
                            .frame(width: availableWidth, alignment: .leading)
                        
                    case .center:
                        contentStack
                            .padding(.horizontal, getHorizontalPadding())
                            .frame(width: availableWidth, alignment: .center)
                        
                    case .right:
                        contentStack
                            .padding(.trailing, getHorizontalPadding())
                            .frame(width: availableWidth, alignment: .trailing)
                        
                    case .balanced:
                        balancedContentStack(width: availableWidth)
                    }
                }
                Spacer(minLength: 0)
            }
        }
    }
    
    @ViewBuilder
    private var headerContentForHugContents: some View {
        VStack(spacing: 0) {
            Spacer(minLength: 0)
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
            Spacer(minLength: 0)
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
