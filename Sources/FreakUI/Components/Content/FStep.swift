//
//  FStep.swift
//  FreakUI
//

import SwiftUI

/// Selects active or inactive step hierarchy.
public enum FStepState: CaseIterable, Sendable, Equatable {
    case active
    case inactive
}

/// A numbered step with a required label and optional description.
public struct FStep: View {
    private let number: Int
    private let label: String
    private let description: String?
    private let state: FStepState
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode

    /// Creates one active or inactive numbered guidance step.
    public init(
        number: Int,
        label: String,
        description: String? = nil,
        state: FStepState = .active,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer
    ) {
        self.number = number
        self.label = label
        self.description = description
        self.state = state
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
    }

    public var body: some View {
        HStack(spacing: size.horizontalPadding) {
            Text(String(number))
                .font(size.numberFont)
                .foregroundStyle(state == .active ? Color.primaryFont : .secondaryFont)
                .frame(width: size.stepDiameter, height: size.stepDiameter)
                .background(.secondaryBackground)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: size.compactGap) {
                Text(label)
                    .font(size.titleFont)
                    .foregroundStyle(state == .active ? Color.primaryFont : .secondaryFont)
                if let description {
                    Text(description)
                        .font(size.bodyFont)
                        .foregroundStyle(state == .active ? Color.secondaryFont : .tertiaryFont)
                }
            }

            if usesAvailableWidth { Spacer(minLength: 0) }
        }
        .fHorizontalSizing(horizontalSizingMode, alignment: .leading)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Step \(number), \(label)")
        .accessibilityValue(state == .active ? "Active" : "Inactive")
    }

    private var usesAvailableWidth: Bool {
        horizontalSizingMode != .hugContents
    }
}

private extension FComponentSize {
    var stepDiameter: CGFloat {
        switch self {
        case .extraExtraSmall: 28
        case .extraSmall: 32
        case .small: 36
        case .medium: 40
        case .large: 46
        case .extraLarge: 52
        case .extraExtraLarge: 60
        }
    }
}
