//
//  FCallout.swift
//  FreakUI
//

import SwiftUI

/// The semantic purpose and color of a callout.
public enum FCalloutType: CaseIterable, Sendable {
    case info
    case tip
    case warning
    case success
}

/// Selects the type's default icon, a custom SF Symbol name, or no icon.
public enum FCalloutIcon: Sendable {
    case automatic
    case custom(String)
    case hidden
}

/// A semantic informational surface with a required title and message.
public struct FCallout: View {
    private let title: String
    private let message: String
    private let type: FCalloutType
    private let icon: FCalloutIcon
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode

    /// Creates a required-title, required-message informational callout.
    public init(
        title: String,
        message: String,
        type: FCalloutType = .info,
        icon: FCalloutIcon = .automatic,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer
    ) {
        self.title = title
        self.message = message
        self.type = type
        self.icon = icon
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
    }

    public var body: some View {
        HStack(alignment: .top, spacing: size.horizontalPadding) {
            if let iconName {
                Image(systemName: iconName)
                    .font(size.iconFont)
                    .foregroundStyle(type.color)
                    .accessibilityHidden(true)
            }

            VStack(alignment: .leading, spacing: size.compactGap) {
                Text(title).font(size.titleFont).foregroundStyle(.primaryFont)
                Text(message).font(size.bodyFont).foregroundStyle(.secondaryFont)
            }

            if usesAvailableWidth { Spacer(minLength: 0) }
        }
        .padding(.horizontal, size.horizontalPadding)
        .padding(.vertical, size.verticalPadding)
        .fHorizontalSizing(horizontalSizingMode, alignment: .leading)
        .background(type.color.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: size.cornerRadius))
        .overlay {
            RoundedRectangle(cornerRadius: size.cornerRadius)
                .stroke(type.color, lineWidth: 0.8)
        }
        .accessibilityElement(children: .combine)
    }

    private var iconName: String? {
        switch icon {
        case .automatic: type.defaultIcon
        case let .custom(name): name
        case .hidden: nil
        }
    }

    private var usesAvailableWidth: Bool {
        horizontalSizingMode != .hugContents
    }
}

@MainActor
private extension FCalloutType {
    var color: Color {
        switch self {
        case .info: .primaryAccent
        case .tip: .primaryAccent
        case .warning: .primaryYellow
        case .success: .primaryGreen
        }
    }

    var defaultIcon: String {
        switch self {
        case .info: "info.circle.fill"
        case .tip: "lightbulb.fill"
        case .warning: "exclamationmark.triangle.fill"
        case .success: "checkmark.circle.fill"
        }
    }
}
