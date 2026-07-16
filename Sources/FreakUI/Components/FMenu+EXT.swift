//
//  FMenu+EXT.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 15.07.2026.
//

import SwiftUI

/// Menu with a trigger that uses FreakUI button styles.
///
/// The menu content remains system-owned. The trigger supports every
/// ``FButtonStyle``, including `.glass` and `.glassProminent` on iOS 26 and
/// macOS 26 or newer. Glass styles fall back to `.secondary` and `.primary`
/// respectively on earlier systems.
///
/// ```swift
/// FMenu(
///     style: .glass,
///     size: .small,
///     sizingMode: .hugContents,
///     title: "Create",
///     leftIcon: "plus",
///     paddings: 0
/// ) {
///     Button("Meal") {
///         // action
///     }
/// }
/// ```
public struct FMenu<MenuContent: View>: View {
    private let style: FButtonStyle
    private let size: FButtonSize
    private let sizingMode: FButtonSizingMode
    private let title: String?
    private let leftIcon: String?
    private let rightIcon: String?
    private let paddings: CGFloat
    private let customColor: Color?
    private let menuContent: MenuContent

    public init(
        style: FButtonStyle,
        size: FButtonSize,
        sizingMode: FButtonSizingMode,
        title: String? = nil,
        leftIcon: String? = nil,
        rightIcon: String? = nil,
        paddings: CGFloat,
        customColor: Color? = nil,
        @ViewBuilder menuContent: () -> MenuContent
    ) {
        self.style = style
        self.size = size
        self.sizingMode = sizingMode
        self.title = title
        self.leftIcon = leftIcon
        self.rightIcon = rightIcon
        self.paddings = paddings
        self.customColor = customColor
        self.menuContent = menuContent()
    }

    private func menu(
        labelStyle: FButtonStyle,
        appliesSurface: Bool
    ) -> some View {
        Menu {
            menuContent
        } label: {
            FButtonLabel(
                style: labelStyle,
                size: size,
                sizingMode: sizingMode,
                title: title,
                leftIcon: leftIcon,
                rightIcon: rightIcon,
                paddings: paddings,
                customColor: customColor,
                appliesSurface: appliesSurface
            )
        }
        .menuStyle(.button)
    }

    @ViewBuilder
    public var body: some View {
        switch style {
        case .glass:
            if #available(iOS 26.0, macOS 26.0, *) {
                menu(labelStyle: .glass, appliesSurface: false)
                    .buttonStyle(.glass)
                    .tint(customColor ?? .primaryAccent)
            } else {
                menu(labelStyle: .secondary, appliesSurface: true)
                    .buttonStyle(.plain)
            }
        case .glassProminent:
            if #available(iOS 26.0, macOS 26.0, *) {
                menu(labelStyle: .glassProminent, appliesSurface: false)
                    .buttonStyle(.glassProminent)
                    .tint(customColor ?? .primaryAccent)
            } else {
                menu(labelStyle: .primary, appliesSurface: true)
                    .buttonStyle(.plain)
            }
        default:
            menu(labelStyle: style, appliesSurface: true)
                .buttonStyle(.plain)
        }
    }
}
