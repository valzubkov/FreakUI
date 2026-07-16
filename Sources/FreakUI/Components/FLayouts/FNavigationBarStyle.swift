//
//  FNavigationBarStyle.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 15.07.2026.
//

/// Defines how FreakUI renders the navigation bar background.
public enum FNavigationBarStyle: Sendable {
    /// Renders a visible navigation bar background using FreakUI colors.
    case solid
    /// Removes the navigation bar background and lets content appear beneath it.
    case transparent
}
