//
//  FInput.swift
//  FreakUI
//

import SwiftUI

#if os(iOS)
import UIKit
#endif

/// Places a visible form label to the left or above its control.
public enum FFormLabelPlacement: CaseIterable, Sendable, Equatable {
    case left
    case top
}

/// Supplies a visible form label or an accessibility-only label.
public enum FFormLabel: Sendable {
    case visible(String, placement: FFormLabelPlacement = .top)
    case accessibilityOnly(String)
}

/// Selects the configured text family or number family for entered content.
public enum FInputTypography: CaseIterable, Sendable, Equatable {
    case text
    case number
}

/// Selects the closest iOS software keyboard; macOS keeps native text entry.
public enum FInputKeyboard: CaseIterable, Sendable {
    case text
    case integer
    case decimal
    case email
    case url
    case phone
    case search
}

/// Controls capitalization for text entry without exposing a platform-only type.
public enum FInputCapitalization: CaseIterable, Sendable {
    case never
    case words
    case sentences
    case characters
}

/// A single-line string or numeric input with locale-aware formatter bindings.
///
/// iOS uses the configured FreakUI surface. macOS preserves the native text
/// field geometry, border, and focus ring; `appearance` has no visual effect.
public struct FInput: View {
    @Binding private var text: String

    private let label: FFormLabel
    private let prompt: String?
    private let typography: FInputTypography
    private let keyboard: FInputKeyboard
    private let capitalization: FInputCapitalization?
    private let autocorrectionDisabled: Bool
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let appearance: FSurfaceAppearance

    /// Creates a string input using text or number typography.
    public init(
        text: Binding<String>,
        label: FFormLabel,
        prompt: String? = nil,
        typography: FInputTypography = .text,
        keyboard: FInputKeyboard = .text,
        capitalization: FInputCapitalization? = .sentences,
        autocorrectionDisabled: Bool = false,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        appearance: FSurfaceAppearance = .outlined
    ) {
        self._text = text
        self.label = label
        self.prompt = prompt
        self.typography = typography
        self.keyboard = keyboard
        self.capitalization = capitalization
        self.autocorrectionDisabled = autocorrectionDisabled
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.appearance = appearance
    }

    /// Creates an integer input with a locale-aware formatter binding.
    public init(
        value: Binding<Int>,
        format: FNumberFormat = .integer,
        label: FFormLabel,
        prompt: String? = nil,
        keyboard: FInputKeyboard = .integer,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        appearance: FSurfaceAppearance = .outlined
    ) {
        self.init(
            text: format.textBinding(for: value),
            label: label,
            prompt: prompt,
            typography: .number,
            keyboard: keyboard,
            capitalization: .never,
            autocorrectionDisabled: true,
            size: size,
            horizontalSizingMode: horizontalSizingMode,
            appearance: appearance
        )
    }

    /// Creates a double input with a locale-aware formatter binding.
    public init(
        value: Binding<Double>,
        format: FNumberFormat = .decimal,
        label: FFormLabel,
        prompt: String? = nil,
        keyboard: FInputKeyboard = .decimal,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        appearance: FSurfaceAppearance = .outlined
    ) {
        self.init(
            text: format.textBinding(for: value),
            label: label,
            prompt: prompt,
            typography: .number,
            keyboard: keyboard,
            capitalization: .never,
            autocorrectionDisabled: true,
            size: size,
            horizontalSizingMode: horizontalSizingMode,
            appearance: appearance
        )
    }

    /// Creates a decimal input with a locale-aware formatter binding.
    public init(
        value: Binding<Decimal>,
        format: FNumberFormat = .decimal,
        label: FFormLabel,
        prompt: String? = nil,
        keyboard: FInputKeyboard = .decimal,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        appearance: FSurfaceAppearance = .outlined
    ) {
        self.init(
            text: format.textBinding(for: value),
            label: label,
            prompt: prompt,
            typography: .number,
            keyboard: keyboard,
            capitalization: .never,
            autocorrectionDisabled: true,
            size: size,
            horizontalSizingMode: horizontalSizingMode,
            appearance: appearance
        )
    }

    public var body: some View {
        switch label {
        case let .visible(label, placement):
            if placement == .left {
                HStack(spacing: size.horizontalPadding) {
                    labelText(label)
                    field(accessibilityLabel: label)
                }
                .fHorizontalSizing(horizontalSizingMode)
            } else {
                VStack(alignment: .leading, spacing: size.compactGap) {
                    labelText(label)
                    field(accessibilityLabel: label)
                }
                .fHorizontalSizing(horizontalSizingMode, alignment: .leading)
            }
        case let .accessibilityOnly(label):
            field(accessibilityLabel: label)
                .fHorizontalSizing(horizontalSizingMode)
        }
    }

    private func labelText(_ label: String) -> some View {
        Text(label).font(size.labelFont).foregroundStyle(.secondaryFont)
    }

    private func field(accessibilityLabel: String) -> some View {
        #if os(iOS)
        TextField("", text: $text, prompt: prompt.map { Text($0) })
            .font(typography == .text ? size.bodyFont : size.numberFont)
            .foregroundStyle(.primaryFont)
            .padding(.horizontal, size.horizontalPadding)
            .frame(minHeight: size.controlHeight)
            .fInputKeyboard(keyboard)
            .fInputCapitalization(capitalization)
            .autocorrectionDisabled(autocorrectionDisabled)
            .fSurface(appearance, cornerRadius: size.cornerRadius)
            .accessibilityLabel(accessibilityLabel)
        #else
        TextField("", text: $text, prompt: prompt.map { Text($0) })
            .font(typography == .text ? size.bodyFont : size.numberFont)
            .foregroundStyle(.primaryFont)
            .autocorrectionDisabled(autocorrectionDisabled)
            .accessibilityLabel(accessibilityLabel)
        #endif
    }
}

private extension View {
    @ViewBuilder
    func fInputKeyboard(_ keyboard: FInputKeyboard) -> some View {
        #if os(iOS)
        keyboardType(keyboard.uiKeyboardType)
        #else
        self
        #endif
    }
}

extension View {
    @ViewBuilder
    func fInputCapitalization(_ capitalization: FInputCapitalization?) -> some View {
        #if os(iOS)
        textInputAutocapitalization(capitalization?.textInputAutocapitalization)
        #else
        self
        #endif
    }
}

#if os(iOS)
private extension FInputKeyboard {
    var uiKeyboardType: UIKeyboardType {
        switch self {
        case .text: .default
        case .integer: .numberPad
        case .decimal: .decimalPad
        case .email: .emailAddress
        case .url: .URL
        case .phone: .phonePad
        case .search: .webSearch
        }
    }
}

private extension FInputCapitalization {
    var textInputAutocapitalization: TextInputAutocapitalization {
        switch self {
        case .never: .never
        case .words: .words
        case .sentences: .sentences
        case .characters: .characters
        }
    }
}
#endif
