//
//  FSelector.swift
//  FreakUI
//

import SwiftUI

/// A toggleable circular-checkmark selector with binding and computed-state initializers.
public struct FSelector: View {
    private let label: String
    private let controlPlacement: FControlPlacement
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let accentColor: Color
    private let haptic: FHapticImpact?
    private let isSelected: @MainActor () -> Bool
    private let onSelect: @MainActor () -> Void
    private let onDeselect: @MainActor () -> Void

    /// Creates a selector that reads and writes a Boolean binding directly.
    public init(
        isSelected: Binding<Bool>,
        label: String,
        controlPlacement: FControlPlacement = .left,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        accentColor: Color = .primaryAccent,
        haptic: FHapticImpact? = nil
    ) {
        self.label = label
        self.controlPlacement = controlPlacement
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.accentColor = accentColor
        self.haptic = haptic
        self.isSelected = { isSelected.wrappedValue }
        self.onSelect = { isSelected.wrappedValue = true }
        self.onDeselect = { isSelected.wrappedValue = false }
    }

    /// Creates a selector from computed state and explicit selection callbacks.
    public init(
        isSelected: @escaping @MainActor () -> Bool,
        label: String,
        controlPlacement: FControlPlacement = .left,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        accentColor: Color = .primaryAccent,
        haptic: FHapticImpact? = nil,
        onSelect: @escaping @MainActor () -> Void,
        onDeselect: @escaping @MainActor () -> Void
    ) {
        self.label = label
        self.controlPlacement = controlPlacement
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.accentColor = accentColor
        self.haptic = haptic
        self.isSelected = isSelected
        self.onSelect = onSelect
        self.onDeselect = onDeselect
    }

    public var body: some View {
        Button {
            if let haptic { FHapticManager.shared.play(haptic) }
            isSelected() ? onDeselect() : onSelect()
        } label: {
            HStack(spacing: size.horizontalPadding) {
                if controlPlacement == .left { selector }
                Text(label).font(size.bodyFont)
                if usesAvailableWidth { Spacer(minLength: 0) }
                if controlPlacement == .right { selector }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .fHorizontalSizing(horizontalSizingMode, alignment: .leading)
        .accessibilityLabel(label)
        .accessibilityValue(isSelected() ? "Selected" : "Not selected")
        .accessibilityAddTraits(isSelected() ? .isSelected : [])
    }

    private var selector: some View {
        Image(systemName: isSelected() ? "checkmark.circle.fill" : "circle")
            .font(size.iconFont)
            .foregroundStyle(isSelected() ? accentColor : .secondaryFont)
            .frame(minWidth: 44, minHeight: 44)
            .accessibilityHidden(true)
    }

    private var usesAvailableWidth: Bool {
        horizontalSizingMode != .hugContents
    }
}
