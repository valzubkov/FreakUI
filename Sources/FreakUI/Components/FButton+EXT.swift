//
//  FButton+EXT.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 15.02.2025.
//

import SwiftUI

public enum FButtonStyle {
    case primary
    case secondary
    case tertiary
    case quaternary
    case outlined
    case outlinedFilled
    case ghost
}

extension FButtonStyle: CaseIterable {
    public static var allCases: [FButtonStyle] = [
        .primary,
        .secondary,
        .tertiary,
        .quaternary,
        .outlined,
        .outlinedFilled,
        .ghost
    ]
    
    public var displayName: String {
        switch self {
        case .primary:
            return "Primary"
        case .secondary:
            return "Secondary"
        case .tertiary:
            return "Tertiary"
        case .quaternary:
            return "Quaternary"
        case .outlined:
            return "Outlined"
        case .outlinedFilled:
            return "Outlined Filled"
        case .ghost:
            return "Ghost"
        }
    }
}

public enum FButtonSizingMode {
    case fillContainer
    case hugContents
}

extension FButtonSizingMode: CaseIterable {
    public static var allCases: [FButtonSizingMode] = [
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

public enum FButtonSize {
    case large
    case medium
    case small
}

extension FButtonSize: CaseIterable {
    public static var allCases: [FButtonSize] = [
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

public struct FButtonModifier: ViewModifier {
    @Environment(\.isEnabled) private var isEnabled: Bool
    
    private let style: FButtonStyle
    private let paddings: CGFloat
    private let verticalPaddings: CGFloat
    private let cornerRadius: CGFloat
    private let customColor: Color?
    
    public init(
        style: FButtonStyle,
        paddings: CGFloat,
        verticalPaddings: CGFloat,
        cornerRadius: CGFloat,
        customColor: Color? = nil
    ) {
        self.style = style
        self.paddings = paddings
        self.verticalPaddings = verticalPaddings
        self.cornerRadius = cornerRadius
        self.customColor = customColor
    }
    
    public func body(content: Content) -> some View {
        content
            .paddings(left: paddings, right: paddings, top: 0, bottom: 0)
            .background(backgroundForStyle)
            .foregroundStyle(foregroundForStyle)
            .cornerRadius(cornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(borderForStyle, lineWidth: 0.8)
            )
    }
    
    /// Defines the background color based on ``FButtonStyle``
    private var backgroundForStyle: Color {
        if let customColor {
            switch style {
            case .primary:
                return isEnabled ?  customColor                 : .secondaryBackground
            case .secondary:
                return isEnabled ?  customColor.opacity(0.1)    : .secondaryBackground
            case .tertiary:
                return isEnabled ? .secondaryBackground         : .secondaryBackground
            case .quaternary:
                return isEnabled ? .tertiaryBackground          : .secondaryBackground
            case .outlined:
                return isEnabled ? .primaryBackground           : .secondaryBackground
            case .outlinedFilled:
                return isEnabled ?  customColor.opacity(0.1)    : .secondaryBackground
            case .ghost:
                return isEnabled ? .clear                       : .clear
            }
            
        } else {
            switch style {
            case .primary:
                return isEnabled ? .primaryAccent               : .secondaryBackground
            case .secondary:
                return isEnabled ? .primaryAccent.opacity(0.2)  : .secondaryBackground
            case .tertiary:
                return isEnabled ? .secondaryBackground         : .secondaryBackground
            case .quaternary:
                return isEnabled ? .tertiaryBackground          : .secondaryBackground
            case .outlined:
                return isEnabled ? .primaryBackground           : .secondaryBackground
            case .outlinedFilled:
                return isEnabled ? .primaryAccent.opacity(0.1)  : .secondaryBackground
            case .ghost:
                return isEnabled ? .clear                       : .clear
            }
        }
    }
    
    /// Defines the foreground color based on ``FButtonStyle``
    private var foregroundForStyle: Color {
        if let customColor {
            switch style {
            case .primary:
                return isEnabled ? .primaryStaticFont          : .secondaryFont
            case .secondary:
                return isEnabled ?  customColor                : .secondaryFont
            case .tertiary:
                return isEnabled ?  customColor                : .secondaryFont
            case .quaternary:
                return isEnabled ?  customColor                : .secondaryFont
            case .outlined:
                return isEnabled ?  customColor                : .secondaryFont
            case .outlinedFilled:
                return isEnabled ?  customColor                : .secondaryFont
            case .ghost:
                return isEnabled ?  customColor                :  customColor.opacity(0.3)
            }
        } else {
            switch style {
            case .primary:
                return isEnabled ? .primaryInvertedFont        : .secondaryFont
            case .secondary:
                return isEnabled ? .primaryAccent              : .secondaryFont
            case .tertiary:
                return isEnabled ? .primaryFont                : .secondaryFont
            case .quaternary:
                return isEnabled ? .primaryAccent              : .secondaryFont
            case .outlined:
                return isEnabled ? .primaryAccent              : .secondaryFont
            case .outlinedFilled:
                return isEnabled ? .primaryAccent              : .secondaryFont
            case .ghost:
                return isEnabled ? .primaryAccent              : .primaryAccent.opacity(0.3)
            }
        }
    }
    
    /// Defines the borders based on ``FButtonStyle``
    private var borderForStyle: Color {
        if let customColor {
            switch style {
            case .primary:
                return isEnabled ? .clear                       : .clear
            case .secondary:
                return isEnabled ? .clear                       : .clear
            case .tertiary:
                return isEnabled ? .clear                       : .clear
            case .quaternary:
                return isEnabled ?  .clear                      : .clear
            case .outlined:
                return isEnabled ?  customColor                 : .clear
            case .outlinedFilled:
                return isEnabled ?  customColor                 : .clear
            case .ghost:
                return isEnabled ? .clear                       : .clear
            }
        } else {
            switch style {
            case .primary:
                return isEnabled ? .clear                       : .clear
            case .secondary:
                return isEnabled ? .clear                       : .clear
            case .tertiary:
                return isEnabled ? .clear                       : .clear
            case .quaternary:
                return isEnabled ? .clear                       : .clear
            case .outlined:
                return isEnabled ? .primaryAccent               : .clear
            case .outlinedFilled:
                return isEnabled ? .primaryAccent               : .clear
            case .ghost:
                return isEnabled ? .clear                       : .clear
            }
        }
    }
}

extension View {
    /// ViewExtension for convenient usage
    ///
    /// - Parameters:
    ///   - style: ``FButtonStyle``
    ///   - height: ``CGFloat``
    ///   - paddings: ``CGFloat``
    ///   - cornerRadius: ``CGFloat``
    ///   - customColor: ``Color``
    public func fButtonModifier(
        style: FButtonStyle,
        paddings: CGFloat,
        verticalPaddings: CGFloat,
        cornerRadius: CGFloat,
        customColor: Color? = nil
    ) -> some View {
        modifier(FButtonModifier(
            style: style,
            paddings: paddings,
            verticalPaddings: verticalPaddings,
            cornerRadius: cornerRadius,
            customColor: customColor
        ))
    }
}

/// Label of ``FButton``
public struct FButtonLabel: View {
    private let style: FButtonStyle
    private let size: FButtonSize
    private let sizingMode: FButtonSizingMode
    private let title: String?
    private let leftIcon: String?
    private let rightIcon: String?
    private let paddings: CGFloat
    private let customColor: Color?
    
    public init(
        style: FButtonStyle,
        size: FButtonSize,
        sizingMode: FButtonSizingMode,
        title: String? = nil,
        leftIcon: String? = nil,
        rightIcon: String? = nil,
        paddings: CGFloat,
        customColor: Color? = nil
    ) {
        self.style = style
        self.size = size
        self.sizingMode = sizingMode
        self.title = title
        self.leftIcon = leftIcon
        self.rightIcon = rightIcon
        self.paddings = paddings
        self.customColor = customColor
    }
    
    /// Defines the size of the title based on ``FButtonSize``
    /// - Returns: ``Font``
    private func getTitleFont() -> Font {
        switch size {
        case .small:
            return .bodyMD
        case .medium:
            return .bodyXL
        case .large:
            return .bodyXXL
        }
    }
    
    /// Defines the size of the icon based on ``FButtonSize``
    /// - Returns: ``Font``
    private func getIconFont() -> Font {
        switch size {
        case .small:
            return .bodySM
        case .medium:
            return .bodyMD
        case .large:
            return .bodyXXL
        }
    }
    
//    /// Defines the height based on ``FButtonSize``
//    /// - Returns: ``CGFloat``
//    private func getHeight() -> CGFloat {
//        switch size {
//        case .small:
//            return .height2XS
//        case .medium:
//            return .heightM
//        case .large:
//            return .height2XL
//        }
//    }
    
    /// Defines the spacing between icon and title based on ``FButtonSize``
    /// - Returns: ``CGFloat``
    private func getGap() -> CGFloat {
        switch size {
        case .small:
            return .padding3XS
        case .medium:
            return .padding2XS
        case .large:
            return .paddingXS
        }
    }
    
    /// Defines the vertical padding based on ``FButtonSize``
    /// - Returns: ``CGFloat``
    private func getVerticalPaddings() -> CGFloat {
        switch size {
        case .large:
            return .padding2XS
        case .medium:
            return .padding3XS
        case .small:
            return .padding4XS
        }
    }
    
    /// Defines the corner radius based on ``FButtonSize``
    /// - Returns:``CGFloat``
    private func getCornerRadius() -> CGFloat {
        switch size {
        case .small:
            return .radius4XS
        case .medium:
            return .radius3XS
        case .large:
            return .radius2XS
        }
    }
    
    public var body: some View {
        HStack(spacing: getGap()) {
            if sizingMode == .fillContainer {
                Spacer()
            }
            if let leftIcon {
                Image(systemName: leftIcon)
                    .font(getIconFont())
            }
            if let title {
                Text(title)
                    .font(getTitleFont())
            }
            if let rightIcon {
                Image(systemName: rightIcon)
                    .font(getIconFont())
            }
            if sizingMode == .fillContainer {
                Spacer()
            }
        }
        .fButtonModifier(
            style: style,
            paddings: paddings,
            verticalPaddings: getVerticalPaddings(),
            cornerRadius: getCornerRadius(),
            customColor: customColor
        )
    }
}

/// Button with 42 appearances of ``FButtonLabel``
///
/// ``FButtonSize``:
/// - primary, secondary, tertiary, quaternary, outlined, outlinedFilled, ghost
///
/// ``FButtonSize``:
/// - large, medium, small
///
/// ``FButtonSizingMode``:
/// - fillContainer, hugContents
///
/// > Note:
/// Title, leftIcon, rightIcon and customColor are optional. If you only need an icon, it doesn't matter if you choose leftIcon or rightIcon.
///
/// > Important:
/// cusomColor overrides the default color of ``FButtonStyle``, do not apply .primaryColor to customColor
///
/// > Tip:
/// If you use .fillContainer as ``FButtonSizingMode``, set paddings to 0
///
/// ```swift
///  FButton(
///    style: .primary,
///    size: .large,
///    sizingMode: .hugContents,
///    title: "Button",
///    icon: "plus",
///    paddings: 24,
///    customColor: .green
///  ) {
///    // action
///  }
///```
public struct FButton: View {
    private let style: FButtonStyle
    private let size: FButtonSize
    private let sizingMode: FButtonSizingMode
    private let title: String?
    private let leftIcon: String?
    private let rightIcon: String?
    private let paddings: CGFloat
    private let customColor: Color?
    private let action: () -> Void
    
    public init(
        style: FButtonStyle,
        size: FButtonSize,
        sizingMode: FButtonSizingMode,
        title: String? = nil,
        leftIcon: String? = nil,
        rightIcon: String? = nil,
        paddings: CGFloat,
        customColor: Color? = nil,
        action: @escaping () -> Void
    ) {
        self.style = style
        self.size = size
        self.sizingMode = sizingMode
        self.title = title
        self.leftIcon = leftIcon
        self.rightIcon = rightIcon
        self.paddings = paddings
        self.customColor = customColor
        self.action = action
    }
    
    public var body: some View {
        Button {
            action()
        } label: {
            FButtonLabel(
                style: style,
                size: size,
                sizingMode: sizingMode,
                title: title,
                leftIcon: leftIcon,
                rightIcon: rightIcon,
                paddings: paddings,
                customColor: customColor
            )
        }
        .buttonStyle(.plain)
    }
}
