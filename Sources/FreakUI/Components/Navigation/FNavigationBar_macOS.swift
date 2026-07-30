//
//  FNavigationBar_macOS.swift
//  FreakUI
//

import SwiftUI

#if os(macOS)

private struct FMacNavigationBarModifier: ViewModifier {
    let style: FNavigationBarStyle
    let backgroundColor: Color

    @ViewBuilder
    func body(content: Content) -> some View {
        switch style {
        case .solid:
            content
                .toolbarBackground(backgroundColor, for: .windowToolbar)
                .toolbarBackground(.visible, for: .windowToolbar)
        case .transparent:
            content.toolbarBackground(.hidden, for: .windowToolbar)
        }
    }
}

private struct FMacRightToolbar<ToolbarView: View>: ViewModifier {
    let toolbarContent: () -> ToolbarView

    func body(content: Content) -> some View {
        content.toolbar {
            if #available(macOS 26.0, *) {
                ToolbarItem(placement: .primaryAction) { toolbarContent() }
                    .sharedBackgroundVisibility(.hidden)
            } else {
                ToolbarItem(placement: .primaryAction) { toolbarContent() }
            }
        }
    }
}

private struct FMacLeftToolbar<ToolbarView: View>: ViewModifier {
    let toolbarContent: () -> ToolbarView

    func body(content: Content) -> some View {
        content.toolbar {
            if #available(macOS 26.0, *) {
                ToolbarItem(placement: .navigation) { toolbarContent() }
                    .sharedBackgroundVisibility(.hidden)
            } else {
                ToolbarItem(placement: .navigation) { toolbarContent() }
            }
        }
    }
}

public extension View {
    /// Applies the shared solid or transparent navigation-bar style on macOS.
    /// Native macOS owns title and action typography.
    func fNavigationBarStyle(
        _ style: FNavigationBarStyle = .solid,
        backgroundColor: Color = .primaryBackground,
        foregroundColor: Color = .primaryFont,
        actionsColor: Color? = nil,
        withSeparator: Bool = true
    ) -> some View {
        modifier(FMacNavigationBarModifier(style: style, backgroundColor: backgroundColor))
    }

    /// Applies the parent-screen navigation treatment.
    func fParentNavigationBar(
        title: String,
        displayMode: FNavigationTitleDisplayMode,
        titleColor: Color = .primaryFont,
        style: FNavigationBarStyle = .solid
    ) -> some View {
        navigationTitle(title).fNavigationBarStyle(style)
    }

    /// Applies the child-screen navigation treatment.
    func fChildNavigationBar(
        title: String,
        displayMode: FNavigationTitleDisplayMode,
        titleColor: Color = .primaryFont,
        style: FNavigationBarStyle = .solid
    ) -> some View {
        navigationTitle(title).fNavigationBarStyle(style)
    }

    /// Applies the modal navigation treatment.
    func fModalNavigationBar(
        title: String,
        displayMode: FNavigationTitleDisplayMode,
        titleColor: Color = .primaryFont,
        style: FNavigationBarStyle = .solid
    ) -> some View {
        navigationTitle(title).fNavigationBarStyle(style)
    }

    /// Places client content at the primary action position.
    func fRightToolbar<Content: View>(
        @ViewBuilder content: @escaping () -> Content
    ) -> some View {
        modifier(FMacRightToolbar(toolbarContent: content))
    }

    /// Places client content at the navigation position.
    func fLeftToolbar<Content: View>(
        @ViewBuilder content: @escaping () -> Content
    ) -> some View {
        modifier(FMacLeftToolbar(toolbarContent: content))
    }
}

#endif
