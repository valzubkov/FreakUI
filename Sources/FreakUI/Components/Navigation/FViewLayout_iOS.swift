//
//  FViewLayout_iOS.swift
//  FreakUI
//

import SwiftUI

#if os(iOS)

/// The established FreakUI navigation layout for parent, child, and modal content.
///
/// The role determines the navigation relationship and whether FreakUI creates
/// a navigation stack for modal content. Add modal actions with ``fLeftToolbar``
/// and ``fRightToolbar`` when the interface requires them.
public struct FViewLayout<Content: View>: View {
    private let role: FViewLayoutRole
    private let title: String
    private let displayMode: FNavigationTitleDisplayMode
    private let titleColor: Color
    private let navigationBarStyle: FNavigationBarStyle
    private let backgroundColor: Color
    private let content: Content

    /// Creates a parent, child, or modal layout.
    public init(
        role: FViewLayoutRole,
        title: String,
        displayMode: FNavigationTitleDisplayMode,
        titleColor: Color = .primaryFont,
        navigationBarStyle: FNavigationBarStyle = .solid,
        backgroundColor: Color = .primaryBackground,
        @ViewBuilder content: () -> Content
    ) {
        self.role = role
        self.title = title
        self.displayMode = displayMode
        self.titleColor = titleColor
        self.navigationBarStyle = navigationBarStyle
        self.backgroundColor = backgroundColor
        self.content = content()
    }

    @ViewBuilder
    public var body: some View {
        switch role {
        case .parent:
            backgroundOwnedContent
                .fParentNavigationBar(
                    title: title,
                    displayMode: displayMode,
                    titleColor: titleColor,
                    style: navigationBarStyle
                )
        case .child:
            backgroundOwnedContent
                .fChildNavigationBar(
                    title: title,
                    displayMode: displayMode,
                    titleColor: titleColor,
                    style: navigationBarStyle
                )
        case .modal:
            NavigationStack {
                backgroundOwnedContent
                    .fModalNavigationBar(
                        title: title,
                        displayMode: displayMode,
                        titleColor: titleColor,
                        style: navigationBarStyle
                    )
            }
        }
    }

    private var backgroundOwnedContent: some View {
        ZStack {
            backgroundColor.ignoresSafeArea()
            VStack { content }
        }
    }
}

#endif
