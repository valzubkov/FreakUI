//
//  FToggle.swift
//  FreakUI
//

import SwiftUI

/// Places a native control before or after its FreakUI label.
public enum FControlPlacement: CaseIterable, Sendable, Equatable {
    case left
    case right
}

/// A native switch paired with FreakUI typography and spacing.
public struct FToggle: View {
    @Binding private var isOn: Bool

    private let label: String
    private let description: String?
    private let controlPlacement: FControlPlacement
    private let activeColor: Color
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode

    /// Creates a native switch with optional supporting description text.
    public init(
        isOn: Binding<Bool>,
        label: String,
        description: String? = nil,
        controlPlacement: FControlPlacement = .right,
        activeColor: Color = .primaryAccent,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer
    ) {
        self._isOn = isOn
        self.label = label
        self.description = description
        self.controlPlacement = controlPlacement
        self.activeColor = activeColor
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
    }

    public var body: some View {
        HStack(spacing: size.horizontalPadding) {
            if controlPlacement == .left { nativeToggle }
            labelContent
            if usesAvailableWidth { Spacer(minLength: 0) }
            if controlPlacement == .right { nativeToggle }
        }
        .fHorizontalSizing(horizontalSizingMode, alignment: .leading)
        .accessibilityElement(children: .combine)
    }

    private var labelContent: some View {
        VStack(alignment: .leading, spacing: size.compactGap) {
            Text(label).font(size.bodyFont).foregroundStyle(.primaryFont)
            if let description {
                Text(description).font(size.captionFont).foregroundStyle(.secondaryFont)
            }
        }
    }

    private var nativeToggle: some View {
        Toggle(label, isOn: $isOn)
            .labelsHidden()
            .toggleStyle(.switch)
            .tint(activeColor)
    }

    private var usesAvailableWidth: Bool {
        horizontalSizingMode != .hugContents
    }
}
