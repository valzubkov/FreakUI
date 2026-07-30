//
//  FTextEditor.swift
//  FreakUI
//

import SwiftUI

/// A multiline string editor with explicit two-axis sizing.
public struct FTextEditor: View {
    @Binding private var text: String

    private let label: FFormLabel
    private let typography: FInputTypography
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let verticalSizingMode: FVerticalSizingMode
    private let appearance: FSurfaceAppearance

    /// Creates a multiline editor with a controlled default height of 160 points.
    public init(
        text: Binding<String>,
        label: FFormLabel,
        typography: FInputTypography = .text,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        verticalSizingMode: FVerticalSizingMode = .fixed(160),
        appearance: FSurfaceAppearance = .outlined
    ) {
        self._text = text
        self.label = label
        self.typography = typography
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.verticalSizingMode = verticalSizingMode
        self.appearance = appearance
    }

    public var body: some View {
        switch label {
        case let .visible(label, placement):
            if placement == .left {
                HStack(alignment: .top, spacing: size.horizontalPadding) {
                    labelText(label)
                    editor(accessibilityLabel: label)
                }
                .fHorizontalSizing(horizontalSizingMode)
            } else {
                VStack(alignment: .leading, spacing: size.compactGap) {
                    labelText(label)
                    editor(accessibilityLabel: label)
                }
                .fHorizontalSizing(horizontalSizingMode, alignment: .leading)
            }
        case let .accessibilityOnly(label):
            editor(accessibilityLabel: label)
                .fHorizontalSizing(horizontalSizingMode)
        }
    }

    private func labelText(_ label: String) -> some View {
        Text(label).font(size.labelFont).foregroundStyle(.secondaryFont)
    }

    private func editor(accessibilityLabel: String) -> some View {
        TextEditor(text: $text)
            .font(typography == .text ? size.bodyFont : size.numberFont)
            .foregroundStyle(.primaryFont)
            .scrollContentBackground(.hidden)
            .padding(size.verticalPadding)
            .fVerticalSizing(verticalSizingMode, alignment: .topLeading)
            .fSurface(appearance, cornerRadius: size.cornerRadius)
            .accessibilityLabel(accessibilityLabel)
    }
}
