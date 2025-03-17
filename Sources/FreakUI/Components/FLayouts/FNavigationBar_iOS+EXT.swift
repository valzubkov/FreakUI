//
//  FNavigationBar_iOS+EXT.swift
//  ConsistentUI
//
//  Created by Valentine Zubkov on 16.03.2025.
//

import SwiftUI

#if os(iOS)

/// Custom navigation bar
///
/// Allows to apply background and foreground colors for navigation bar title, tint color for actions and define separator visibility
public struct NavigationBarModifier: ViewModifier {
    public init(
        backgroundColor: Color = .primaryBackground,
        foregroundColor: Color = .primaryFont,
        tintColor: Color?,
        withSeparator: Bool = true
    ){
        let navBarAppearance = UINavigationBarAppearance()
        navBarAppearance.titleTextAttributes = [.foregroundColor: UIColor(foregroundColor)]
        navBarAppearance.largeTitleTextAttributes = [.foregroundColor: UIColor(foregroundColor)]
        navBarAppearance.backgroundColor = UIColor(backgroundColor)
        
        if !withSeparator {
            navBarAppearance.shadowColor = .clear
        }
        
        UINavigationBar.appearance().standardAppearance = navBarAppearance
        UINavigationBar.appearance().compactAppearance = navBarAppearance
        UINavigationBar.appearance().scrollEdgeAppearance = navBarAppearance
        
        if let tintColor = tintColor {
            UINavigationBar.appearance().tintColor = UIColor(tintColor)
        }
    }
    
    public func body(content: Content) -> some View {
        content
    }
}

/// Navigation bar for parent views
///
/// Applies ``.navigationBarStyle``, defines ``displayMode`` and declares title
public struct NavigationBarParentView: ViewModifier {
    private let title: String
    private let displayMode: NavigationBarItem.TitleDisplayMode
    
    public init(
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode
    ) {
        self.title = title
        self.displayMode = displayMode
    }
    
    public func body(content: Content) -> some View {
        content
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(displayMode)
            .navigationBarStyle(
                backgroundColor: .primaryBackground,
                foregroundColor: .primaryAccent,
                actionsColor: .primaryAccent,
                withSeparator: false
            )
    }
}

/// Navigation bar for child views
///
/// Applies ``.navigationBarStyle``, defines ``displayMode``, declares title, sets the background to ``.primaryBackground`` and hides ``scrollContentBackground``
public struct NavigationBarChildView: ViewModifier {
    private let title: String
    private let displayMode: NavigationBarItem.TitleDisplayMode
    
    public init(
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode
    ) {
        self.title = title
        self.displayMode = displayMode
    }
    
    public func body(content: Content) -> some View {
        content
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(displayMode)
            .navigationBarStyle(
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
///
/// Defines ``displayMode``, declares ``title``, sets the background to ``.primaryBackground`` and hides ``scrollContentBackground``, sets the accentColor to ``.primaryAccent``
public struct NavigationBarSheetView: ViewModifier {
    private let title: String
    private let displayMode: NavigationBarItem.TitleDisplayMode
    
    public init(
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode
    ) {
        self.title = title
        self.displayMode = displayMode
    }
    
    public func body(content: Content) -> some View {
        content
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(displayMode)
            .background(.primaryBackground)
            .scrollContentBackground(.hidden)
            .accentColor(.primaryAccent)
    }
}

/// Place content in the right toolbar of the navigation bar
///
/// > Note:
/// Having ``NavigationView`` or ``NavigationStack`` is required
///
/// ```swift
/// NavigationStack {
///   // content
///     .rightToolbar {
///       // content
///     }
/// }
///```
public struct RightToolbar: ViewModifier {
    private let toolbarContent: () -> AnyView
    
    public init(
        toolbarContent: @escaping () -> AnyView
    ) {
        self.toolbarContent = toolbarContent
    }

    public func body(content: Content) -> some View {
        content
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    toolbarContent()
                }
            }
    }
}

/// Place content in the left toolbar of the navigation bar
///
/// > Note:
/// Having ``NavigationView`` or ``NavigationStack`` is required
///
/// ```swift
/// NavigationStack {
///   // content
///     .leftToolbar {
///       // content
///     }
/// }
///```
public struct LeftToolbar: ViewModifier {
    private let toolbarContent: () -> AnyView
    
    public init(
        toolbarContent: @escaping () -> AnyView
    ) {
        self.toolbarContent = toolbarContent
    }

    public func body(content: Content) -> some View {
        content
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    toolbarContent()
                }
            }
    }
}

extension View {
    /// Convenient method to call ``NavigationBarModifier``
    ///
    /// - Parameters:
    ///   - backgroundColor: by default set to ``.primaryBackground``
    ///   - foregroundColor: by default set to ``.primaryFont``
    ///   - actionsColor: by default set to ``nil``, applying ``.primaryAccent`` is suggested
    ///   - withSeparator: by default set to ``false``
    public func navigationBarStyle(
        backgroundColor: Color = .primaryBackground,
        foregroundColor: Color = .primaryFont,
        actionsColor: Color? = nil,
        withSeparator: Bool = true
    ) -> some View {
        self.modifier(
            NavigationBarModifier(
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
        displayMode: NavigationBarItem.TitleDisplayMode
    ) -> some View {
        self.modifier(NavigationBarParentView(
            title: title,
            displayMode: displayMode
        ))
    }
    
    /// Convenient method to call ``NavigationBarChildView``
    public func navigationBarChildView(
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode
    ) -> some View {
        self.modifier(NavigationBarChildView(
            title: title,
            displayMode: displayMode
        ))
    }
    
    /// Convenient method to call ``NavigationBarSheetView``
    public func navigationBarSheetView(
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode
    ) -> some View {
        self.modifier(NavigationBarSheetView(
            title: title,
            displayMode: displayMode
        ))
    }
    
    /// Convenient method to call ``RightToolbar``
    public func rightToolbar<Content: View>(@ViewBuilder content: @escaping () -> Content) -> some View {
        self.modifier(RightToolbar(toolbarContent: { AnyView(content()) }))
    }
    
    /// Convenient method to call ``LeftToolbar``
    public func leftToolbar<Content: View>(@ViewBuilder content: @escaping () -> Content) -> some View {
        self.modifier(LeftToolbar(toolbarContent: { AnyView(content()) }))
    }
}

#endif
