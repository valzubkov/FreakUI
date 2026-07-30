//
//  FIndicator.swift
//  FreakUI
//

import SwiftUI

/// The lifecycle state and semantic color communicated by an indicator.
public enum FIndicatorState: Sendable {
    case active
    case paused
    case idle
    case finished
    case failed
    case custom(Color)
}

/// Places the indicator ellipse before or after its label.
public enum FIndicatorEllipsePlacement: CaseIterable, Sendable, Equatable {
    case left
    case right
}

/// Resolves indicator label color independently from ellipse color.
public enum FIndicatorLabelColor: Sendable {
    case primary
    case secondary
    case indicator
    case custom(Color)
}

/// Displays an ellipse alone or together with a label.
public enum FIndicatorPresentation: Sendable {
    case ellipse
    case labeled(
        ellipsePlacement: FIndicatorEllipsePlacement = .left,
        labelColor: FIndicatorLabelColor = .primary
    )
}

/// Communicates a lifecycle or state without presenting alert or category semantics.
public struct FIndicator: View {
    private let label: String
    private let state: FIndicatorState
    private let presentation: FIndicatorPresentation
    private let size: FComponentSize

    /// Creates an ellipse-only or labeled indicator for a lifecycle state.
    public init(
        _ label: String,
        state: FIndicatorState,
        presentation: FIndicatorPresentation = .labeled(),
        size: FComponentSize = .medium
    ) {
        self.label = label
        self.state = state
        self.presentation = presentation
        self.size = size
    }

    public var body: some View {
        switch presentation {
        case .ellipse:
            ellipse
                .accessibilityLabel(label)
                .accessibilityValue(state.accessibilityLabel)
        case let .labeled(placement, labelColor):
            HStack(spacing: size.compactGap) {
                if placement == .left { ellipse }
                Text(label)
                    .font(size.captionFont)
                    .foregroundStyle(labelColor.color(indicator: indicatorColor))
                if placement == .right { ellipse }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(label)
            .accessibilityValue(state.accessibilityLabel)
        }
    }

    private var ellipse: some View {
        Circle()
            .fill(indicatorColor)
            .frame(width: size.indicatorDiameter, height: size.indicatorDiameter)
    }

    private var indicatorColor: Color {
        switch state {
        case .active: .primaryGreen
        case .paused: .primaryYellow
        case .idle: .secondaryFont
        case .finished: .primaryAccent
        case .failed: .primaryRed
        case let .custom(color): color
        }
    }
}

private extension FIndicatorState {
    var accessibilityLabel: String {
        switch self {
        case .active: "Active"
        case .paused: "Paused"
        case .idle: "Idle"
        case .finished: "Finished"
        case .failed: "Failed"
        case .custom: "Custom state"
        }
    }
}

@MainActor
private extension FIndicatorLabelColor {
    func color(indicator: Color) -> Color {
        switch self {
        case .primary: .primaryFont
        case .secondary: .secondaryFont
        case .indicator: indicator
        case let .custom(color): color
        }
    }
}

private extension FComponentSize {
    var indicatorDiameter: CGFloat {
        switch self {
        case .extraExtraSmall: 6
        case .extraSmall: 8
        case .small: 10
        case .medium: 12
        case .large: 14
        case .extraLarge: 16
        case .extraExtraLarge: 18
        }
    }
}
