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
///       title: "Home"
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
    private let closeButton: (() -> Void)?
    private let content: Content
    
    public init(
        hierarchy: FViewLayoutHierarchy,
        title: String,
        closeButton: @escaping () -> Void,
        @ViewBuilder content: () -> Content
    ) {
        self.heirarchy = hierarchy
        self.title = title
        self.closeButton = closeButton
        self.content = content()
    }
    
    public init(
        hierarchy: FViewLayoutHierarchy,
        title: String,
        @ViewBuilder content: () -> Content
    ) {
        self.heirarchy = hierarchy
        self.title = title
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
        case .child:
            VStack {
                content
            }
            .navigationTitle(title)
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
                ToolbarItem(placement: .primaryAction) {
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
                ToolbarItem(placement: .navigation) {
                    toolbarContent()
                }
            }
    }
}

extension View {
    /// Convenient method to call ``AsPopUp``
    public func asPopUp() -> some View {
        modifier(AsPopUp())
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
