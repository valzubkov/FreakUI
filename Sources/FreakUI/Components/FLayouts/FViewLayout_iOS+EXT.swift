//
//  FViewLayout_iOS+EXT.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 15.12.2024.
//

import SwiftUI

#if os(iOS)

public enum FViewLayoutHierarchy {
    case parent
    case child
    case sheet
}

/// View layout with navigation bar for 3 types of views
///
/// ``FViewLayoutHierarchy``
///
/// Choose `.parent` for main views, it can be easily wrapped with  `NavigationStack`. Choose `.child` for views, which are accessed form parent view. Choose `.sheet` for sheet views.
/// Navigation titles use ``Color/primaryFont`` by default. Pass `titleColor`
/// to override the title without changing the accent color of navigation actions.
/// On iOS 26, use an explicit `.inline` or `.large` display mode when the
/// override must be guaranteed; `.automatic` remains system-rendered.
///
/// ```swift
/// NavigationStack(path: $path) {
///  FViewLayout(
///       hierarchy: .parent,
///       title: "Home",
///       displayMode: .large,
///       titleColor: .primaryAccent,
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
    private let displayMode: NavigationBarItem.TitleDisplayMode
    private let titleColor: Color
    private let navigationBarStyle: FNavigationBarStyle
    private let content: Content
    
    public init(
        hierarchy: FViewLayoutHierarchy,
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode,
        titleColor: Color = .primaryFont,
        navigationBarStyle: FNavigationBarStyle = .solid,
        @ViewBuilder content: () -> Content
    ) {
        self.heirarchy = hierarchy
        self.title = title
        self.displayMode = displayMode
        self.titleColor = titleColor
        self.navigationBarStyle = navigationBarStyle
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
            .navigationBarParentView(
                title: title,
                displayMode: displayMode,
                titleColor: titleColor,
                style: navigationBarStyle
            )
        case .child:
            VStack {
                content
            }
            .navigationBarChildView(
                title: title,
                displayMode: displayMode,
                titleColor: titleColor,
                style: navigationBarStyle
            )
        case .sheet:
            NavigationStack {
                VStack {
                    content
                }
                .navigationBarSheetView(
                    title: title,
                    displayMode: displayMode,
                    titleColor: titleColor,
                    style: navigationBarStyle
                )
            }
        }
    }
    
    public var body: some View {
        contentPlacement
    }
}

#endif
