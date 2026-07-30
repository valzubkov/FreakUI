//
//  FViewLayout_macOS.swift
//  FreakUI
//

import SwiftUI

#if os(macOS)

/// The established FreakUI navigation layout for parent, child, and sheet content.
///
/// Sheet layouts include the established FreakUI header and dismiss themselves
/// through the provided close button.
public struct FViewLayout<Content: View>: View {
    @Environment(\.dismiss) private var dismiss

    private let role: FViewLayoutRole
    private let title: String
    private let displayMode: FNavigationTitleDisplayMode
    private let titleColor: Color
    private let navigationBarStyle: FNavigationBarStyle
    private let backgroundColor: Color
    private let content: Content

    /// Creates a parent, child, or sheet layout.
    public init(
        role: FViewLayoutRole,
        title: String,
        displayMode: FNavigationTitleDisplayMode,
        titleColor: Color = .primaryAccent,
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
        case .parent, .child:
            backgroundOwnedContent
                .navigationTitle(title)
                .fNavigationBarStyle(navigationBarStyle, backgroundColor: backgroundColor)
        case .sheet:
            ZStack {
                backgroundColor.ignoresSafeArea()
                VStack(alignment: .leading, spacing: .paddingStandard) {
                    HStack(alignment: .center, spacing: .paddingS) {
                        FTitle(
                            title,
                            style: .title,
                            size: .medium,
                            labelColor: titleColor
                        )
                        Spacer(minLength: 0)
                        FButton(
                            style: .ghost,
                            size: .medium,
                            horizontalSizingMode: .hugContents,
                            rightIcon: "xmark",
                            accessibilityLabel: "Close",
                            action: { dismiss() }
                        )
                    }
                    content
                }
                .padding(.horizontal, .paddingFixed72)
                .padding(.top, .paddingFixed32)
                .padding(.bottom, .paddingFixed48)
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
