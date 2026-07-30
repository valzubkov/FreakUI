//
//  FNavigationBar_iOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 16.03.2025.
//

import SwiftUI

#if os(iOS)
import UIKit

/// Custom navigation bar
///
/// Applies background and foreground colors, action tint, separator visibility,
/// and the configured FreakUI text family to the live native navigation bar.
struct NavigationBarModifier: ViewModifier {
    private let style: FNavigationBarStyle
    private let backgroundColor: Color
    private let foregroundColor: Color
    private let tintColor: Color?
    private let withSeparator: Bool
    private let usesTypographyBridge: Bool

    init(
        style: FNavigationBarStyle = .solid,
        backgroundColor: Color = .primaryBackground,
        foregroundColor: Color = .primaryFont,
        tintColor: Color?,
        withSeparator: Bool = true
    ) {
        self.init(
            style: style,
            backgroundColor: backgroundColor,
            foregroundColor: foregroundColor,
            tintColor: tintColor,
            withSeparator: withSeparator,
            usesTypographyBridge: true
        )
    }

    init(
        style: FNavigationBarStyle,
        backgroundColor: Color,
        foregroundColor: Color,
        tintColor: Color?,
        withSeparator: Bool,
        usesTypographyBridge: Bool
    ) {
        self.style = style
        self.backgroundColor = backgroundColor
        self.foregroundColor = foregroundColor
        self.tintColor = tintColor
        self.withSeparator = withSeparator
        self.usesTypographyBridge = usesTypographyBridge
    }

    private var typographyBridge: some View {
        FNavigationBarTypographyBridge(
            foregroundColor: UIColor(foregroundColor),
            tintColor: tintColor.map(UIColor.init),
            withSeparator: withSeparator
        )
        .frame(width: 0, height: 0)
    }

    @ViewBuilder
    func body(content: Content) -> some View {
        switch style {
        case .solid:
            if usesTypographyBridge {
                content
                    .toolbarBackground(backgroundColor, for: .navigationBar)
                    .toolbarBackground(.visible, for: .navigationBar)
                    .background {
                        typographyBridge
                    }
            } else {
                content
                    .toolbarBackground(backgroundColor, for: .navigationBar)
                    .toolbarBackground(.visible, for: .navigationBar)
                    .tint(tintColor ?? foregroundColor)
            }
        case .transparent:
            if usesTypographyBridge {
                content
                    .toolbarBackground(.hidden, for: .navigationBar)
                    .background {
                        typographyBridge
                    }
            } else {
                content
                    .toolbarBackground(.hidden, for: .navigationBar)
                    .tint(tintColor ?? foregroundColor)
            }
        }
    }
}

/// Renders explicit FreakUI navigation titles in SwiftUI before the first
/// visible frame. Each iOS 26 display mode installs only its matching toolbar
/// placement to avoid the system rendering inline and large custom titles at
/// the same time. Automatic titles remain native because their mode is inherited.
/// Native title mutation remains only before iOS 26 where SwiftUI has no
/// equivalent large-title toolbar placement.
private struct FNavigationTitleModifier: ViewModifier {
    let title: String
    let displayMode: NavigationBarItem.TitleDisplayMode
    let titleColor: Color
    let style: FNavigationBarStyle

    private var inlineTitle: some View {
        Text(title)
            .font(.titleS(weight: .semibold))
            .foregroundStyle(titleColor)
            .lineLimit(1)
    }

    private var largeTitle: some View {
        Text(title)
            .font(FFontResolver.textFont(pointSize: 34, weight: .bold))
            .foregroundStyle(titleColor)
            .lineLimit(1)
            .frame(maxWidth: .infinity, alignment: .leading)
    }

    @ViewBuilder
    func body(content: Content) -> some View {
        if #available(iOS 26.0, *) {
            if displayMode == .inline {
                configured(content, usesTypographyBridge: false)
                    .toolbar {
                        ToolbarItem(placement: .title) {
                            inlineTitle
                        }
                    }
            } else if displayMode == .large {
                configured(content, usesTypographyBridge: false)
                    .toolbar {
                        ToolbarItem(placement: .largeTitle) {
                            largeTitle
                        }
                    }
            } else {
                configured(content, usesTypographyBridge: false)
            }
        } else if displayMode == .inline {
            configured(content, usesTypographyBridge: false)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        inlineTitle
                    }
                }
        } else {
            configured(content, usesTypographyBridge: true)
        }
    }

    private func configured(
        _ content: Content,
        usesTypographyBridge: Bool
    ) -> some View {
        content
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(displayMode)
            .modifier(
                NavigationBarModifier(
                    style: style,
                    backgroundColor: .primaryBackground,
                    foregroundColor: titleColor,
                    tintColor: .primaryAccent,
                    withSeparator: false,
                    usesTypographyBridge: usesTypographyBridge
                )
            )
    }
}

/// Navigation bar for parent views
struct NavigationBarParentView: ViewModifier {
    private let title: String
    private let displayMode: NavigationBarItem.TitleDisplayMode
    private let titleColor: Color
    private let style: FNavigationBarStyle
    
    init(
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode,
        titleColor: Color = .primaryFont,
        style: FNavigationBarStyle = .solid
    ) {
        self.title = title
        self.displayMode = displayMode
        self.titleColor = titleColor
        self.style = style
    }
    
    func body(content: Content) -> some View {
        content
            .modifier(
                FNavigationTitleModifier(
                    title: title,
                    displayMode: displayMode,
                    titleColor: titleColor,
                    style: style
                )
            )
    }
}

/// Navigation bar for child views
struct NavigationBarChildView: ViewModifier {
    private let title: String
    private let displayMode: NavigationBarItem.TitleDisplayMode
    private let titleColor: Color
    private let style: FNavigationBarStyle
    
    init(
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode,
        titleColor: Color = .primaryFont,
        style: FNavigationBarStyle = .solid
    ) {
        self.title = title
        self.displayMode = displayMode
        self.titleColor = titleColor
        self.style = style
    }
    
    func body(content: Content) -> some View {
        content
            .modifier(
                FNavigationTitleModifier(
                    title: title,
                    displayMode: displayMode,
                    titleColor: titleColor,
                    style: style
                )
            )
            .background(.primaryBackground)
            .scrollContentBackground(.hidden)
    }
}

/// Navigation bar for sheet views
struct NavigationBarSheetView: ViewModifier {
    private let title: String
    private let displayMode: NavigationBarItem.TitleDisplayMode
    private let titleColor: Color
    private let style: FNavigationBarStyle
    
    init(
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode,
        titleColor: Color = .primaryFont,
        style: FNavigationBarStyle = .solid
    ) {
        self.title = title
        self.displayMode = displayMode
        self.titleColor = titleColor
        self.style = style
    }
    
    func body(content: Content) -> some View {
        content
            .modifier(
                FNavigationTitleModifier(
                    title: title,
                    displayMode: displayMode,
                    titleColor: titleColor,
                    style: style
                )
            )
            .background(.primaryBackground)
            .scrollContentBackground(.hidden)
            .accentColor(.primaryAccent)
    }
}

/// Place content in the right toolbar of the navigation bar
///
/// The toolbar does not add a surface to its content. Use `.glass` or
/// `.glassProminent` on ``FButton`` or ``FMenu`` when a glass surface is needed.
///
/// > Note:
/// Having `NavigationView` or `NavigationStack` is required
///
/// ```swift
/// NavigationStack {
///   // content
///     .fRightToolbar {
///       // content
///     }
/// }
///```
struct RightToolbar<ToolbarView: View>: ViewModifier {
    private let toolbarContent: () -> ToolbarView
    
    init(
        @ViewBuilder toolbarContent: @escaping () -> ToolbarView
    ) {
        self.toolbarContent = toolbarContent
    }

    func body(content: Content) -> some View {
        content
            .toolbar {
                if #available(iOS 26.0, *) {
                    ToolbarItem(placement: .topBarTrailing) {
                        toolbarContent()
                    }
                    .sharedBackgroundVisibility(.hidden)
                } else {
                    ToolbarItem(placement: .topBarTrailing) {
                        toolbarContent()
                    }
                }
            }
    }
}

/// Place content in the left toolbar of the navigation bar
///
/// The toolbar does not add a surface to its content. Use `.glass` or
/// `.glassProminent` on ``FButton`` or ``FMenu`` when a glass surface is needed.
///
/// > Note:
/// Having `NavigationView` or `NavigationStack` is required
///
/// ```swift
/// NavigationStack {
///   // content
///     .fLeftToolbar {
///       // content
///     }
/// }
///```
struct LeftToolbar<ToolbarView: View>: ViewModifier {
    private let toolbarContent: () -> ToolbarView
    
    init(
        @ViewBuilder toolbarContent: @escaping () -> ToolbarView
    ) {
        self.toolbarContent = toolbarContent
    }

    func body(content: Content) -> some View {
        content
            .toolbar {
                if #available(iOS 26.0, *) {
                    ToolbarItem(placement: .topBarLeading) {
                        toolbarContent()
                    }
                    .sharedBackgroundVisibility(.hidden)
                } else {
                    ToolbarItem(placement: .topBarLeading) {
                        toolbarContent()
                    }
                }
            }
    }
}

extension View {
    /// Applies a solid or transparent navigation bar background.
    ///
    /// FreakUI preserves the native navigation bar and reapplies the configured
    /// text family after SwiftUI finishes configuring the current destination.
    ///
    /// ```swift
    /// content
    ///     .navigationTitle("Statistics")
    ///     .navigationBarTitleDisplayMode(.inline)
    ///     .fNavigationBarStyle(.transparent)
    /// ```
    public func fNavigationBarStyle(
        _ style: FNavigationBarStyle = .solid,
        backgroundColor: Color = .primaryBackground,
        foregroundColor: Color = .primaryFont,
        actionsColor: Color? = nil,
        withSeparator: Bool = true
    ) -> some View {
        self.modifier(
            NavigationBarModifier(
                style: style,
                backgroundColor: backgroundColor,
                foregroundColor: foregroundColor,
                tintColor: actionsColor,
                withSeparator: withSeparator
            )
        )
    }
    
    /// Applies the established parent-screen navigation treatment.
    public func fParentNavigationBar(
        title: String,
        displayMode: FNavigationTitleDisplayMode,
        titleColor: Color = .primaryFont,
        style: FNavigationBarStyle = .solid
    ) -> some View {
        self.modifier(NavigationBarParentView(
            title: title,
            displayMode: displayMode.native,
            titleColor: titleColor,
            style: style
        ))
    }
    
    /// Applies the established pushed-child navigation treatment.
    public func fChildNavigationBar(
        title: String,
        displayMode: FNavigationTitleDisplayMode,
        titleColor: Color = .primaryFont,
        style: FNavigationBarStyle = .solid
    ) -> some View {
        self.modifier(NavigationBarChildView(
            title: title,
            displayMode: displayMode.native,
            titleColor: titleColor,
            style: style
        ))
    }
    
    /// Applies the established modal navigation treatment.
    public func fModalNavigationBar(
        title: String,
        displayMode: FNavigationTitleDisplayMode,
        titleColor: Color = .primaryFont,
        style: FNavigationBarStyle = .solid
    ) -> some View {
        self.modifier(NavigationBarSheetView(
            title: title,
            displayMode: displayMode.native,
            titleColor: titleColor,
            style: style
        ))
    }
    
    /// Places client content at the trailing navigation-toolbar position.
    public func fRightToolbar<Content: View>(@ViewBuilder content: @escaping () -> Content) -> some View {
        self.modifier(RightToolbar(toolbarContent: content))
    }
    
    /// Places client content at the leading navigation-toolbar position.
    public func fLeftToolbar<Content: View>(@ViewBuilder content: @escaping () -> Content) -> some View {
        self.modifier(LeftToolbar(toolbarContent: content))
    }
}

private extension FNavigationTitleDisplayMode {
    var native: NavigationBarItem.TitleDisplayMode {
        switch self {
        case .inherited: .automatic
        case .inline: .inline
        case .large: .large
        }
    }
}

#endif
