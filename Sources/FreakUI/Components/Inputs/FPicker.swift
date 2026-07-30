//
//  FPicker.swift
//  FreakUI
//

import SwiftUI

/// Selects menu, segmented, or iOS wheel picker presentation.
public enum FPickerPresentation: CaseIterable, Sendable, Equatable {
    case menu
    case segmented
    case wheel
}

/// A native picker with FreakUI presentation, sizing, and controllable height.
///
/// Use `verticalSizingMode: .fixed(...)` to control a wheel picker's visible
/// height on iOS. The same strict sizing API remains available to every
/// presentation; wheel requests fall back to menu presentation on macOS.
public struct FPicker<SelectionValue, OptionsContent>: View
where SelectionValue: Hashable, OptionsContent: View {
    @Binding private var selection: SelectionValue

    private let presentation: FPickerPresentation
    private let label: FFormLabel
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let verticalSizingMode: FVerticalSizingMode
    private let optionsContent: OptionsContent

    /// Creates a picker whose client-owned option views supply their native selection tags.
    public init(
        selection: Binding<SelectionValue>,
        presentation: FPickerPresentation = .menu,
        label: FFormLabel,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        @ViewBuilder options: () -> OptionsContent
    ) {
        self._selection = selection
        self.presentation = presentation
        self.label = label
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.optionsContent = options()
    }

    public var body: some View {
        Group {
            switch label {
            case let .visible(label, placement):
                if placement == .left {
                    HStack(spacing: size.horizontalPadding) {
                        labelText(label)
                        if usesAvailableWidth { Spacer(minLength: 0) }
                        picker(accessibilityLabel: label)
                    }
                } else {
                    VStack(alignment: .leading, spacing: size.compactGap) {
                        labelText(label)
                        picker(accessibilityLabel: label)
                    }
                }
            case let .accessibilityOnly(accessibilityLabel):
                picker(accessibilityLabel: accessibilityLabel)
            }
        }
        .fSizing(horizontal: horizontalSizingMode, vertical: verticalSizingMode, alignment: .leading)
    }

    private func labelText(_ label: String) -> some View {
        Text(label)
            .font(size.bodyFont)
            .foregroundStyle(.primaryFont)
            .accessibilityHidden(true)
    }

    @ViewBuilder
    private func picker(accessibilityLabel: String) -> some View {
        let picker = Picker(selection: $selection) {
            optionsContent
        } label: {
            Text(accessibilityLabel)
        }
        .font(size.bodyFont)
        .tint(.primaryAccent)

        switch presentation {
        case .menu:
            picker.pickerStyle(.menu)
        case .segmented:
            picker.pickerStyle(.segmented)
        case .wheel:
            #if os(iOS)
            picker.pickerStyle(.wheel)
            #else
            picker.pickerStyle(.menu)
            #endif
        }
    }

    private var usesAvailableWidth: Bool {
        horizontalSizingMode != .hugContents
    }
}
