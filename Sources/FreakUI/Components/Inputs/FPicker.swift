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

/// Places a visible picker label to the left or above the control.
public enum FPickerLabelPlacement: CaseIterable, Sendable, Equatable {
    case left
    case top
}

/// Supplies a visible picker label or an accessibility-only label.
public enum FPickerLabelPresentation: Sendable {
    case visible(placement: FPickerLabelPlacement = .left)
    case accessibilityOnly(String)
}

/// A data-driven native picker with explicit presentation and controllable height.
///
/// Use `verticalSizingMode: .fixed(...)` to control a wheel picker's visible
/// height on iOS. The same strict sizing API remains available to every
/// presentation; wheel requests fall back to menu presentation on macOS.
public struct FPicker<Options, Label, OptionContent>: View
where Options: RandomAccessCollection, Options.Element: Hashable, Label: View, OptionContent: View {
    @Binding private var selection: Options.Element

    private let options: Options
    private let presentation: FPickerPresentation
    private let labelPresentation: FPickerLabelPresentation
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let verticalSizingMode: FVerticalSizingMode
    private let label: Label
    private let optionContent: (Options.Element) -> OptionContent

    /// Creates a picker from hashable options and a bound selected option.
    public init(
        selection: Binding<Options.Element>,
        options: Options,
        presentation: FPickerPresentation = .menu,
        labelPresentation: FPickerLabelPresentation = .visible(),
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        verticalSizingMode: FVerticalSizingMode = .hugContents,
        @ViewBuilder label: () -> Label,
        @ViewBuilder optionContent: @escaping (Options.Element) -> OptionContent
    ) {
        self._selection = selection
        self.options = options
        self.presentation = presentation
        self.labelPresentation = labelPresentation
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.label = label()
        self.optionContent = optionContent
    }

    public var body: some View {
        Group {
            switch labelPresentation {
            case let .visible(placement):
                if placement == .left {
                    HStack(spacing: size.horizontalPadding) {
                        label.font(size.bodyFont)
                        if usesAvailableWidth { Spacer(minLength: 0) }
                        picker(accessibilityLabel: nil)
                    }
                } else {
                    VStack(alignment: .leading, spacing: size.compactGap) {
                        label.font(size.bodyFont)
                        picker(accessibilityLabel: nil)
                    }
                }
            case let .accessibilityOnly(accessibilityLabel):
                picker(accessibilityLabel: accessibilityLabel)
            }
        }
        .fSizing(horizontal: horizontalSizingMode, vertical: verticalSizingMode, alignment: .leading)
    }

    @ViewBuilder
    private func picker(accessibilityLabel: String?) -> some View {
        let picker = Picker(selection: $selection) {
            ForEach(Array(options), id: \.self) { option in
                optionContent(option).tag(option)
            }
        } label: {
            Text(accessibilityLabel ?? "Selection")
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
