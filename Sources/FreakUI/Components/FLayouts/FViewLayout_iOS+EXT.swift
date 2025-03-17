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
/// ``FViewLayoutHierarchy``:
/// - parent, child, sheet
///
/// Choose ``.parent`` for main views, it can be easily wrapped with  ``NavigationStack``. Choose ``.child`` for views, which are accessed form parent view. Choose ``.sheet`` for sheet views.
///
/// > Note:
/// Refresh is optional.
///
/// ```swift
/// NavigationStack(path: $path) {
///  FViewLayout(
///       hierarchy: .parent,
///       title: "Home",
///       displayMode: .large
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
    private let content: Content
    private let refresh: (() -> Void)?
    
    public init(
        hierarchy: FViewLayoutHierarchy,
        title: String,
        displayMode: NavigationBarItem.TitleDisplayMode,
        @ViewBuilder content: () -> Content,
        refresh: (() -> Void)? = nil
    ) {
        self.heirarchy = hierarchy
        self.title = title
        self.displayMode = displayMode
        self.content = content()
        self.refresh = refresh
    }
    
    @ViewBuilder
    private var contentPlacement: some View {
        switch heirarchy {
        case .parent:
            VStack {
                ZStack {
                    Color.primaryBackground.ignoresSafeArea(.all)
                    
                    if let refresh {
                        ScrollView {
                            content
                            Spacer()
                        }
                        .refreshable {
                            refresh()
                        }
                    } else {
                        ScrollView {
                            content
                            Spacer()
                        }
                    }
                }
            }
            .navigationBarParentView(title: title, displayMode: displayMode)
        case .child:
            VStack {
                content
            }
            .navigationBarChildView(title: title, displayMode: displayMode)
        case .sheet:
            NavigationView {
                VStack {
                    content
                    Spacer()
                }
                .navigationBarSheetView(title: title, displayMode: displayMode)
            }
        }
    }
    
    public var body: some View {
        contentPlacement
    }
}

#endif


