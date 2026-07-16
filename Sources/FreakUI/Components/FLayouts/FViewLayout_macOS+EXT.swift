//
//  FViewLayout_macOS+EXT.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 20.02.2025.
//

import SwiftUI

#if os(macOS)

public enum FViewLayoutHierarchy {
    case parent
    case child
    case popup
}

/// View layout with navigation bar for 3 types of views
///
/// ``FViewLayoutHierarchy``
///
/// Choose `.parent` for main views, it can be easily wrapped with  `NavigationStack`. Choose `.child` for views, which are accessed form parent view. Choose `.popup` for popup views.
///
/// > Note:
/// Refresh is optional.
///
/// ```swift
/// NavigationStack(path: $path) {
///  FViewLayout(
///       hierarchy: .parent,
///       title: "Home",
///       navigationBarStyle: .solid
///   ) {
///      // content
///   }
///   .navigationDestination(for: Destinations.self) { destination in
///      switch destination {
///      /// destinations
///   }
///}
///```
public struct FViewLayout<Content: View>: View {
    private let heirarchy: FViewLayoutHierarchy
    private let title: String
    private let navigationBarStyle: FNavigationBarStyle
    private let closeButton: (() -> Void)?
    private let content: Content
    
    public init(
        hierarchy: FViewLayoutHierarchy,
        title: String,
        navigationBarStyle: FNavigationBarStyle = .solid,
        closeButton: @escaping () -> Void,
        @ViewBuilder content: () -> Content
    ) {
        self.heirarchy = hierarchy
        self.title = title
        self.navigationBarStyle = navigationBarStyle
        self.closeButton = closeButton
        self.content = content()
    }
    
    public init(
        hierarchy: FViewLayoutHierarchy,
        title: String,
        navigationBarStyle: FNavigationBarStyle = .solid,
        @ViewBuilder content: () -> Content
    ) {
        self.heirarchy = hierarchy
        self.title = title
        self.navigationBarStyle = navigationBarStyle
        self.closeButton = nil
        self.content = content()
    }
    
    @ViewBuilder
    private var contentPlacement: some View {
        switch heirarchy {
        case .parent:
            ZStack {
                Color.primaryBackground.ignoresSafeArea(.all)
                
                VStack {
                    content
                }
            }
            .navigationTitle(title)
            .navigationBarStyle(navigationBarStyle)
        case .child:
            VStack {
                content
            }
            .navigationTitle(title)
            .navigationBarStyle(navigationBarStyle)
        case .popup:
            VStack(alignment: .leading) {
                HStack {
                    FTitle(
                        style: .title,
                        type: .plain,
                        size: .medium,
                        uppercased: false,
                        label: title,
                        labelColor: .primaryAccent
                    )
                    if let closeButton {
                        FButton(
                            style: .ghost,
                            size: .large,
                            sizingMode: .hugContents,
                            rightIcon: "xmark",
                            paddings: 0
                        ) {
                            closeButton()
                        }
                    }
                }
                content
            }
            .asPopUp()
        }
    }
    
    public var body: some View {
        contentPlacement
    }
}

/// Applies a solid or transparent background to the containing window toolbar.
public struct NavigationBarModifier: ViewModifier {
    private let style: FNavigationBarStyle
    private let backgroundColor: Color

    public init(
        style: FNavigationBarStyle = .solid,
        backgroundColor: Color = .primaryBackground
    ) {
        self.style = style
        self.backgroundColor = backgroundColor
    }

    @ViewBuilder
    public func body(content: Content) -> some View {
        switch style {
        case .solid:
            content
                .toolbarBackground(backgroundColor, for: .windowToolbar)
                .toolbarBackground(.visible, for: .windowToolbar)
        case .transparent:
            content
                .toolbarBackground(.hidden, for: .windowToolbar)
        }
    }
}

/// Applies paddings for the popup look
public struct AsPopUp: ViewModifier {
    public init() {}
    
    public func body(content: Content) -> some View {
        content
            .paddings(left: .paddingFixed72, right: .paddingFixed72, top: .paddingFixed32, bottom: .paddingFixed48)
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
                if #available(macOS 26.0, *) {
                    ToolbarItem(placement: .primaryAction) {
                        toolbarContent()
                    }
                    .sharedBackgroundVisibility(.hidden)
                } else {
                    ToolbarItem(placement: .primaryAction) {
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
                if #available(macOS 26.0, *) {
                    ToolbarItem(placement: .navigation) {
                        toolbarContent()
                    }
                    .sharedBackgroundVisibility(.hidden)
                } else {
                    ToolbarItem(placement: .navigation) {
                        toolbarContent()
                    }
                }
            }
    }
}

extension View {
    /// Applies a solid or transparent background to the containing window toolbar.
    public func navigationBarStyle(
        _ style: FNavigationBarStyle = .solid,
        backgroundColor: Color = .primaryBackground
    ) -> some View {
        modifier(NavigationBarModifier(
            style: style,
            backgroundColor: backgroundColor
        ))
    }

    /// Convenient method to call ``AsPopUp``
    public func asPopUp() -> some View {
        modifier(AsPopUp())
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
