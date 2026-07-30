//
//  FTransactionRow.swift
//  FreakUI
//

import SwiftUI

/// A transaction summary row with optional category and interaction.
public struct FTransactionRow: View {
    private let title: String
    private let amount: FValueType
    private let date: FValueType
    private let category: FCategory?
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let interaction: FInteraction

    /// Creates a transaction summary with an optional fully configured category view.
    public init(
        title: String,
        amount: FValueType,
        date: FValueType,
        category: FCategory? = nil,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        interaction: FInteraction = .none
    ) {
        self.title = title
        self.amount = amount
        self.date = date
        self.category = category
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.interaction = interaction
    }

    public var body: some View {
        FInteractiveContent(interaction: interaction) {
            HStack(alignment: .center, spacing: size.horizontalPadding) {
                VStack(alignment: .leading, spacing: size.compactGap) {
                    Text(title).font(size.emphasizedBodyFont).foregroundStyle(.primaryFont)
                    HStack(spacing: size.compactGap) {
                        Text(date.formattedValue).font(size.captionFont).foregroundStyle(.secondaryFont)
                        if let category { category }
                    }
                }
                if usesAvailableWidth { Spacer(minLength: 0) }
                Text(amount.formattedValue).font(size.numberFont).foregroundStyle(.primaryFont)
                if interaction.showsNavigationAffordance { FNavigationChevron(size: size) }
            }
            .padding(.horizontal, size.horizontalPadding)
            .padding(.vertical, size.verticalPadding)
            .contentShape(Rectangle())
            .fHorizontalSizing(horizontalSizingMode)
        }
        .accessibilityElement(children: .combine)
    }

    private var usesAvailableWidth: Bool {
        horizontalSizingMode != .hugContents
    }
}
