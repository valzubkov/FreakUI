//
//  FNavigationBar_iOS+EXT.swift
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
public struct NavigationBarModifier: ViewModifier {
    private let style: FNavigationBarStyle
    private let backgroundColor: Color
    private let foregroundColor: Color
    private let tintColor: Color?
    private let withSeparator: Bool

    public init(
        style: FNavigationBarStyle = .solid,
        backgroundColor: Color = .primaryBackground,
        foregroundColor: Color = .primaryFont,
        tintColor: Color?,
        withSeparator: Bool = true
    ){
        self.style = style
        self.backgroundColor = backgroundColor
        self.foregroundColor = foregroundColor
        self.tintColor = tintColor
        self.withSeparator = withSeparator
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
    public func body(content: Content) -> some View {
        switch style {
        case .solid:
            content
                .toolbarBackground(backgroundColor, for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
                .background {
                    typographyBridge
                }
        case .transparent:
            content
                .toolbarBackground(.hidden, for: .navigationBar)
                .background {
                    typographyBridge
                }
        }
    }
}

/// Navigation bar for parent views
public struct NavigationBarParentView: ViewModifier {
    private let title: String
    private let displayMode: NavigationBarItem.TitleDisplayMode
    private let style: FNavigationBarStyle
    
    public init(
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode,
        style: FNavigationBarStyle = .solid
    ) {
        self.title = title
        self.displayMode = displayMode
        self.style = style
    }
    
    public func body(content: Content) -> some View {
        content
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(displayMode)
            .navigationBarStyle(
                style,
                backgroundColor: .primaryBackground,
                foregroundColor: .primaryAccent,
                actionsColor: .primaryAccent,
                withSeparator: false
            )
    }
}

/// Navigation bar for child views
public struct NavigationBarChildView: ViewModifier {
    private let title: String
    private let displayMode: NavigationBarItem.TitleDisplayMode
    private let style: FNavigationBarStyle
    
    public init(
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode,
        style: FNavigationBarStyle = .solid
    ) {
        self.title = title
        self.displayMode = displayMode
        self.style = style
    }
    
    public func body(content: Content) -> some View {
        content
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(displayMode)
            .navigationBarStyle(
                style,
                backgroundColor: .primaryBackground,
                foregroundColor: .primaryAccent,
                actionsColor: .primaryAccent,
                withSeparator: false
            )
            .background(.primaryBackground)
            .scrollContentBackground(.hidden)
    }
}

/// Navigation bar for sheet views
public struct NavigationBarSheetView: ViewModifier {
    private let title: String
    private let displayMode: NavigationBarItem.TitleDisplayMode
    private let style: FNavigationBarStyle
    
    public init(
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode,
        style: FNavigationBarStyle = .solid
    ) {
        self.title = title
        self.displayMode = displayMode
        self.style = style
    }
    
    public func body(content: Content) -> some View {
        content
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(displayMode)
            .navigationBarStyle(
                style,
                backgroundColor: .primaryBackground,
                foregroundColor: .primaryAccent,
                actionsColor: .primaryAccent,
                withSeparator: false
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
///     .rightToolbar {
///       // content
///     }
/// }
///```
public struct RightToolbar<ToolbarView: View>: ViewModifier {
    private let toolbarContent: () -> ToolbarView
    
    public init(
        @ViewBuilder toolbarContent: @escaping () -> ToolbarView
    ) {
        self.toolbarContent = toolbarContent
    }

    public func body(content: Content) -> some View {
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
///     .leftToolbar {
///       // content
///     }
/// }
///```
public struct LeftToolbar<ToolbarView: View>: ViewModifier {
    private let toolbarContent: () -> ToolbarView
    
    public init(
        @ViewBuilder toolbarContent: @escaping () -> ToolbarView
    ) {
        self.toolbarContent = toolbarContent
    }

    public func body(content: Content) -> some View {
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
    /// FreakUI preserves the native navigation bar. The active theme seeds its
    /// initial typography and color, then this modifier reapplies the current
    /// destination's appearance after SwiftUI finishes configuring it.
    ///
    /// ```swift
    /// content
    ///     .navigationTitle("Statistics")
    ///     .navigationBarTitleDisplayMode(.inline)
    ///     .navigationBarStyle(.transparent)
    /// ```
    public func navigationBarStyle(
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
    
    /// Convenient method to call ``NavigationBarParentView``
    public func navigationBarParentView(
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode,
        style: FNavigationBarStyle = .solid
    ) -> some View {
        self.modifier(NavigationBarParentView(
            title: title,
            displayMode: displayMode,
            style: style
        ))
    }
    
    /// Convenient method to call ``NavigationBarChildView``
    public func navigationBarChildView(
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode,
        style: FNavigationBarStyle = .solid
    ) -> some View {
        self.modifier(NavigationBarChildView(
            title: title,
            displayMode: displayMode,
            style: style
        ))
    }
    
    /// Convenient method to call ``NavigationBarSheetView``
    public func navigationBarSheetView(
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode,
        style: FNavigationBarStyle = .solid
    ) -> some View {
        self.modifier(NavigationBarSheetView(
            title: title,
            displayMode: displayMode,
            style: style
        ))
    }
    
    /// Convenient method to call ``RightToolbar``
    public func rightToolbar<Content: View>(@ViewBuilder content: @escaping () -> Content) -> some View {
        self.modifier(RightToolbar(toolbarContent: content))
    }
    
    /// Convenient method to call ``LeftToolbar``
    public func leftToolbar<Content: View>(@ViewBuilder content: @escaping () -> Content) -> some View {
        self.modifier(LeftToolbar(toolbarContent: content))
    }
}

#endif
