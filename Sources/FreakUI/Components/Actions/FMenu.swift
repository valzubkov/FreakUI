//
//  FMenu.swift
//  FreakUI
//

import SwiftUI

/// A native menu whose trigger uses the same styles and scale as `FButton`.
public struct FMenu<MenuContent: View>: View {
    private let style: FButtonStyle
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let title: String?
    private let leftIcon: String?
    private let rightIcon: String?
    private let customColor: Color?
    private let accessibilityLabel: String?
    private let haptic: FHapticImpact?
    private let menuContent: MenuContent

    /// Creates a native menu with a FreakUI-owned trigger.
    ///
    /// Supply at least one of `title`, `leftIcon`, or `rightIcon`. Icon-only
    /// triggers require `accessibilityLabel`; native menu rows remain system-owned.
    public init(
        style: FButtonStyle = .secondary,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        title: String? = nil,
        leftIcon: String? = nil,
        rightIcon: String? = nil,
        customColor: Color? = nil,
        accessibilityLabel: String? = nil,
        haptic: FHapticImpact? = nil,
        @ViewBuilder menuContent: () -> MenuContent
    ) {
        assert(title != nil || leftIcon != nil || rightIcon != nil, "FMenu requires a title or icon.")
        assert(title != nil || accessibilityLabel != nil, "Icon-only FMenu requires an accessibility label.")
        self.style = style
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.title = title
        self.leftIcon = leftIcon
        self.rightIcon = rightIcon
        self.customColor = customColor
        self.accessibilityLabel = accessibilityLabel
        self.haptic = haptic
        self.menuContent = menuContent()
    }

    public var body: some View {
        styledMenu
            .accessibilityLabel(accessibilityLabel ?? title ?? "")
            .simultaneousGesture(TapGesture().onEnded {
                if let haptic { FHapticManager.shared.play(haptic) }
            })
    }

    @ViewBuilder
    private var styledMenu: some View {
        switch style {
        case .glass:
            if #available(iOS 26.0, macOS 26.0, *) {
                menu(appliesSurface: false, fallbackStyle: .glass)
                    .buttonStyle(.glass)
                    .tint(customColor ?? .primaryAccent)
            } else {
                menu(appliesSurface: true, fallbackStyle: .secondary).buttonStyle(.plain)
            }
        case .glassProminent:
            if #available(iOS 26.0, macOS 26.0, *) {
                menu(appliesSurface: false, fallbackStyle: .glassProminent)
                    .buttonStyle(.glassProminent)
                    .tint(customColor ?? .primaryAccent)
            } else {
                menu(appliesSurface: true, fallbackStyle: .primary).buttonStyle(.plain)
            }
        default:
            menu(appliesSurface: true, fallbackStyle: style).buttonStyle(.plain)
        }
    }

    private func menu(appliesSurface: Bool, fallbackStyle: FButtonStyle) -> some View {
        Menu {
            menuContent
        } label: {
            HStack(spacing: size.compactGap) {
                if let leftIcon { Image(systemName: leftIcon).font(size.iconFont) }
                if let title { Text(title).font(size.emphasizedBodyFont) }
                if let rightIcon { Image(systemName: rightIcon).font(size.iconFont) }
            }
            .modifier(
                FMenuSurface(
                    appliesSurface: appliesSurface,
                    style: fallbackStyle,
                    size: size,
                    horizontalSizingMode: horizontalSizingMode,
                    customColor: customColor
                )
            )
            .fMinimumHitTarget()
        }
        .menuStyle(.button)
    }
}

private struct FMenuSurface: ViewModifier {
    let appliesSurface: Bool
    let style: FButtonStyle
    let size: FComponentSize
    let horizontalSizingMode: FHorizontalSizingMode
    let customColor: Color?

    @ViewBuilder
    func body(content: Content) -> some View {
        if appliesSurface {
            content.fButtonModifier(
                style: style,
                size: size,
                horizontalSizingMode: horizontalSizingMode,
                customColor: customColor
            )
        } else {
            content
                .padding(.horizontal, size.horizontalPadding)
                .padding(.vertical, size.verticalPadding)
                .fHorizontalSizing(horizontalSizingMode)
        }
    }
}
