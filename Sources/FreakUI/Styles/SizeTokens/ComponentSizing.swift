//
//  ComponentSizing.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 15.07.2026.
//

import SwiftUI

/// The shared seven-step visual scale used by FreakUI components.
///
/// A component size controls component-specific typography, padding, gaps,
/// icon scale, and other visual metrics. It does not independently prescribe
/// the component's width or height.
public enum FComponentSize: CaseIterable, Sendable, Equatable {
    case extraExtraSmall
    case extraSmall
    case small
    case medium
    case large
    case extraLarge
    case extraExtraLarge
}

extension FComponentSize {
    var displayName: String {
        switch self {
        case .extraExtraSmall: "Extra Extra Small"
        case .extraSmall: "Extra Small"
        case .small: "Small"
        case .medium: "Medium"
        case .large: "Large"
        case .extraLarge: "Extra Large"
        case .extraExtraLarge: "Extra Extra Large"
        }
    }

    var smaller: FComponentSize {
        switch self {
        case .extraExtraSmall: .extraExtraSmall
        case .extraSmall: .extraExtraSmall
        case .small: .extraSmall
        case .medium: .small
        case .large: .medium
        case .extraLarge: .large
        case .extraExtraLarge: .extraLarge
        }
    }
}

/// Controls how a FreakUI component occupies horizontal space.
public enum FHorizontalSizingMode: Sendable, Equatable {
    /// Uses only the width required by the component's contents.
    case hugContents

    /// Expands to the maximum width proposed by the parent.
    case fillContainer

    /// Uses the supplied width in points.
    case fixed(CGFloat)
}

/// Controls how a FreakUI component occupies vertical space.
public enum FVerticalSizingMode: Sendable, Equatable {
    /// Uses only the height required by the component's contents.
    case hugContents

    /// Expands to the maximum height proposed by the parent.
    case fillContainer

    /// Uses the supplied height in points.
    case fixed(CGFloat)
}

/// Aligns content inside a FreakUI component that has additional horizontal space.
public enum FContentAlignment: CaseIterable, Sendable, Equatable {
    case left
    case center
    case right
}

extension FContentAlignment {
    var alignment: Alignment {
        switch self {
        case .left: .leading
        case .center: .center
        case .right: .trailing
        }
    }

    var horizontalAlignment: HorizontalAlignment {
        switch self {
        case .left: .leading
        case .center: .center
        case .right: .trailing
        }
    }
}

extension View {
    @ViewBuilder
    func fSizing(
        horizontal: FHorizontalSizingMode,
        vertical: FVerticalSizingMode,
        alignment: Alignment = .center
    ) -> some View {
        switch (horizontal, vertical) {
        case (.hugContents, .hugContents):
            self
        case (.fillContainer, .hugContents):
            frame(maxWidth: .infinity, alignment: alignment)
        case let (.fixed(width), .hugContents):
            frame(width: fNonnegative(width), alignment: alignment)
        case (.hugContents, .fillContainer):
            frame(maxHeight: .infinity, alignment: alignment)
        case (.fillContainer, .fillContainer):
            frame(maxWidth: .infinity, maxHeight: .infinity, alignment: alignment)
        case let (.fixed(width), .fillContainer):
            frame(width: fNonnegative(width))
                .frame(maxHeight: .infinity, alignment: alignment)
        case let (.hugContents, .fixed(height)):
            frame(height: fNonnegative(height), alignment: alignment)
        case let (.fillContainer, .fixed(height)):
            frame(height: fNonnegative(height))
                .frame(maxWidth: .infinity, alignment: alignment)
        case let (.fixed(width), .fixed(height)):
            frame(
                width: fNonnegative(width),
                height: fNonnegative(height),
                alignment: alignment
            )
        }
    }

    @ViewBuilder
    func fHorizontalSizing(
        _ mode: FHorizontalSizingMode,
        alignment: Alignment = .center
    ) -> some View {
        switch mode {
        case .hugContents:
            self
        case .fillContainer:
            frame(maxWidth: .infinity, alignment: alignment)
        case let .fixed(width):
            frame(width: fNonnegative(width), alignment: alignment)
        }
    }

    @ViewBuilder
    func fVerticalSizing(
        _ mode: FVerticalSizingMode,
        alignment: Alignment = .center
    ) -> some View {
        switch mode {
        case .hugContents:
            self
        case .fillContainer:
            frame(maxHeight: .infinity, alignment: alignment)
        case let .fixed(height):
            frame(height: fNonnegative(height), alignment: alignment)
        }
    }
}

private func fNonnegative(_ value: CGFloat) -> CGFloat {
    assert(value >= 0, "FreakUI fixed dimensions must be nonnegative.")
    return max(0, value)
}
