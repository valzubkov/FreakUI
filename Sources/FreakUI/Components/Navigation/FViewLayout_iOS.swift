//
//  FViewLayout_iOS.swift
//  FreakUI
//

import SwiftUI

#if os(iOS)

/// The established FreakUI navigation layout for parent, child, and modal content.
///
/// Use the `role:` initializer for `.parent` and `.child`; use the dedicated
/// `modalTitle:` initializer whenever the layout owns modal close behavior.
public struct FViewLayout<Content: View>: View {
    private let role: FViewLayoutRole
    private let title: String
    private let displayMode: FNavigationTitleDisplayMode
    private let titleColor: Color
    private let navigationBarStyle: FNavigationBarStyle
    private let backgroundColor: Color
    private let closeTitle: String?
    private let closeHaptic: FHapticImpact?
    private let closeAction: (@MainActor () -> Void)?
    private let content: Content

    /// Creates a parent or child layout without modal close configuration.
    public init(
        role: FViewLayoutRole,
        title: String,
        displayMode: FNavigationTitleDisplayMode,
        titleColor: Color = .primaryFont,
        navigationBarStyle: FNavigationBarStyle = .solid,
        backgroundColor: Color = .primaryBackground,
        @ViewBuilder content: () -> Content
    ) {
        assert(role != .modal, "Use FViewLayout(modalTitle:...) for modal content.")
        self.role = role
        self.title = title
        self.displayMode = displayMode
        self.titleColor = titleColor
        self.navigationBarStyle = navigationBarStyle
        self.backgroundColor = backgroundColor
        self.closeTitle = nil
        self.closeHaptic = nil
        self.closeAction = nil
        self.content = content()
    }

    /// Creates a modal layout with a required close action.
    public init(
        modalTitle: String,
        displayMode: FNavigationTitleDisplayMode,
        titleColor: Color = .primaryFont,
        navigationBarStyle: FNavigationBarStyle = .solid,
        backgroundColor: Color = .primaryBackground,
        closeTitle: String,
        closeHaptic: FHapticImpact? = nil,
        closeAction: @escaping @MainActor () -> Void,
        @ViewBuilder content: () -> Content
    ) {
        self.role = .modal
        self.title = modalTitle
        self.displayMode = displayMode
        self.titleColor = titleColor
        self.navigationBarStyle = navigationBarStyle
        self.backgroundColor = backgroundColor
        self.closeTitle = closeTitle
        self.closeHaptic = closeHaptic
        self.closeAction = closeAction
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
                    .fLeftToolbar {
                        if let closeTitle, let closeAction {
                            FToolbarAction(closeTitle, style: .dismiss, haptic: closeHaptic, action: closeAction)
                        }
                    }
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
