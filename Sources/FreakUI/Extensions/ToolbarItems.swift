//
//  ToolbarItems.swift
//  FreakUI
//

import SwiftUI

/// The semantic role of a text-only toolbar action.
public enum FToolbarActionStyle: CaseIterable, Sendable {
    case primary
    case dismiss
}

/// A text-only action intended for navigation and window toolbars.
public struct FToolbarAction: View {
    @Environment(\.isEnabled) private var isEnabled

    private let title: String
    private let style: FToolbarActionStyle
    private let haptic: FHapticImpact?
    private let action: @MainActor () -> Void

    /// Creates a toolbar action with optional interaction feedback.
    public init(
        _ title: String,
        style: FToolbarActionStyle = .primary,
        haptic: FHapticImpact? = nil,
        action: @escaping @MainActor () -> Void
    ) {
        self.title = title
        self.style = style
        self.haptic = haptic
        self.action = action
    }

    public var body: some View {
        Button {
            if let haptic { FHapticManager.shared.play(haptic) }
            action()
        } label: {
            Text(title)
                .foregroundStyle(foregroundColor)
                .fMinimumHitTarget()
        }
        .buttonStyle(.plain)
    }

    private var foregroundColor: Color {
        guard isEnabled else { return .primaryAccent.opacity(0.3) }
        return switch style {
        case .primary, .dismiss: .primaryAccent
        }
    }
}
