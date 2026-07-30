//
//  FCounter.swift
//  FreakUI
//

import SwiftUI

/// Supplies a visible counter label or an accessibility-only label.
public enum FCounterLabel: Sendable {
    case visible(String)
    case accessibilityOnly(String)
}

/// An integer stepper with FreakUI presentation and adjustable accessibility.
public struct FCounter: View {
    @Binding private var value: Int

    private let range: ClosedRange<Int>
    private let step: Int
    private let label: FCounterLabel
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let haptic: FHapticImpact?

    /// Creates an integer counter constrained to a closed range and positive step.
    public init(
        value: Binding<Int>,
        in range: ClosedRange<Int>,
        step: Int = 1,
        label: FCounterLabel,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .hugContents,
        haptic: FHapticImpact? = nil
    ) {
        assert(step > 0, "FCounter step must be positive.")
        self._value = value
        self.range = range
        self.step = max(1, step)
        self.label = label
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.haptic = haptic
    }

    public var body: some View {
        HStack(spacing: size.compactGap) {
            if case let .visible(text) = label {
                Text(text).font(size.bodyFont)
                if usesAvailableWidth { Spacer(minLength: size.compactGap) }
            }

            controlButton(icon: "minus", disabled: value <= range.lowerBound, action: decrement)

            Text(String(value))
                .font(size.numberFont)
                .monospacedDigit()
                .frame(minWidth: size.controlHeight)
                .accessibilityHidden(true)

            controlButton(icon: "plus", disabled: value >= range.upperBound, action: increment)
        }
        .fHorizontalSizing(horizontalSizingMode)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(labelText)
        .accessibilityValue(String(value))
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment: increment()
            case .decrement: decrement()
            @unknown default: break
            }
        }
    }

    private func controlButton(
        icon: String,
        disabled: Bool,
        action: @escaping @MainActor () -> Void
    ) -> some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(size.iconFont)
                .frame(width: size.controlHeight, height: size.controlHeight)
                .background(.secondaryBackground)
                .clipShape(RoundedRectangle(cornerRadius: size.cornerRadius))
                .fMinimumHitTarget()
        }
        .buttonStyle(.plain)
        .disabled(disabled)
    }

    private func increment() {
        guard value < range.upperBound else { return }
        let (candidate, overflowed) = value.addingReportingOverflow(step)
        value = overflowed ? range.upperBound : min(range.upperBound, candidate)
        if let haptic { FHapticManager.shared.play(haptic) }
    }

    private func decrement() {
        guard value > range.lowerBound else { return }
        let (candidate, overflowed) = value.subtractingReportingOverflow(step)
        value = overflowed ? range.lowerBound : max(range.lowerBound, candidate)
        if let haptic { FHapticManager.shared.play(haptic) }
    }

    private var labelText: String {
        switch label {
        case let .visible(text), let .accessibilityOnly(text): text
        }
    }

    private var usesAvailableWidth: Bool {
        horizontalSizingMode != .hugContents
    }
}
