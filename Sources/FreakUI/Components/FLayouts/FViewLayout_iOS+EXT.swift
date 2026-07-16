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
///
/// ```swift
/// NavigationStack(path: $path) {
///  FViewLayout(
///       hierarchy: .parent,
///       title: "Home",
///       displayMode: .large,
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
    private let navigationBarStyle: FNavigationBarStyle
    private let content: Content
    
    public init(
        hierarchy: FViewLayoutHierarchy,
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode,
        navigationBarStyle: FNavigationBarStyle = .solid,
        @ViewBuilder content: () -> Content
    ) {
        self.heirarchy = hierarchy
        self.title = title
        self.displayMode = displayMode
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
                style: navigationBarStyle
            )
        case .child:
            VStack {
                content
            }
            .navigationBarChildView(
                title: title,
                displayMode: displayMode,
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

