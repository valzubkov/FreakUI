//
//  FNavigationBarStyle.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 15.07.2026.
//

/// Defines how FreakUI renders the navigation bar background.
public enum FNavigationBarStyle: CaseIterable, Sendable {
    /// Renders a visible navigation bar background using FreakUI colors.
    case solid
    /// Removes the navigation bar background and lets content appear beneath it.
    case transparent
}

/// The semantic navigation-title mode used consistently on iOS and macOS.
public enum FNavigationTitleDisplayMode: CaseIterable, Sendable {
    case inherited
    case inline
    case large
}

/// The navigation relationship of a FreakUI view layout.
public enum FViewLayoutRole: CaseIterable, Sendable, Equatable {
    case parent
    case child
    case sheet
}
