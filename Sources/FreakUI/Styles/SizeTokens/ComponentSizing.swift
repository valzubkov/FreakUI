//
//  ComponentSizing.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 15.07.2026.
//

import SwiftUI

/// Shared visual size for FreakUI components.
///
/// A component size defines its visual hierarchy, such as typography, paddings, gaps and icon scale. It does not define a fixed width or height.
///
/// Use ``FHorizontalSizingMode`` and ``FVerticalSizingMode`` to control how a component is laid out by its parent.
public enum FComponentSize {
    case extraExtraSmall
    case extraSmall
    case small
    case medium
    case large
    case extraLarge
    case extraExtraLarge
}

extension FComponentSize: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FComponentSize] = [
        .extraExtraSmall,
        .extraSmall,
        .small,
        .medium,
        .large,
        .extraLarge,
        .extraExtraLarge
    ]

    public var displayName: String {
        switch self {
        case .extraExtraSmall:
            return "Extra Extra Small"
        case .extraSmall:
            return "Extra Small"
        case .small:
            return "Small"
        case .medium:
            return "Medium"
        case .large:
            return "Large"
        case .extraLarge:
            return "Extra Large"
        case .extraExtraLarge:
            return "Extra Extra Large"
        }
    }
}

/// Horizontal sizing mode for FreakUI components.
///
/// Use `.fixed` together with a `width` parameter.
public enum FHorizontalSizingMode {
    case hugContents
    case fillContainer
    case fixed
}

extension FHorizontalSizingMode: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FHorizontalSizingMode] = [
        .hugContents,
        .fillContainer,
        .fixed
    ]

    public var displayName: String {
        switch self {
        case .hugContents:
            return "Hug"
        case .fillContainer:
            return "Fill"
        case .fixed:
            return "Fixed"
        }
    }
}

/// Vertical sizing mode for FreakUI components.
///
/// Use `.fixed` together with a `height` parameter. `.fillContainer` should be used only when the parent provides a bounded height.
public enum FVerticalSizingMode {
    case hugContents
    case fillContainer
    case fixed
}

extension FVerticalSizingMode: CaseIterable {
    nonisolated(unsafe) public static var allCases: [FVerticalSizingMode] = [
        .hugContents,
        .fillContainer,
        .fixed
    ]

    public var displayName: String {
        switch self {
        case .hugContents:
            return "Hug"
        case .fillContainer:
            return "Fill"
        case .fixed:
            return "Fixed"
        }
    }
}

extension View {
    /// Applies FreakUI horizontal and vertical sizing modes to a view.
    @ViewBuilder
    func fSizing(
        horizontalSizingMode: FHorizontalSizingMode,
        verticalSizingMode: FVerticalSizingMode,
        width: CGFloat? = nil,
        height: CGFloat? = nil,
        alignment: Alignment = .center
    ) -> some View {
        switch (horizontalSizingMode, verticalSizingMode) {
        case (.hugContents, .hugContents):
            self
        case (.fillContainer, .hugContents):
            self.frame(maxWidth: .infinity, alignment: alignment)
        case (.fixed, .hugContents):
            self.frame(width: width, alignment: alignment)
        case (.hugContents, .fillContainer):
            self.frame(maxHeight: .infinity, alignment: alignment)
        case (.fillContainer, .fillContainer):
            self.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: alignment)
        case (.fixed, .fillContainer):
            self
                .frame(width: width)
                .frame(maxHeight: .infinity, alignment: alignment)
        case (.hugContents, .fixed):
            self.frame(height: height, alignment: alignment)
        case (.fillContainer, .fixed):
            self
                .frame(height: height)
                .frame(maxWidth: .infinity, alignment: alignment)
        case (.fixed, .fixed):
            self.frame(width: width, height: height, alignment: alignment)
        }
    }
}
