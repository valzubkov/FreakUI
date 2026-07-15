//
//  DataRows+macOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 01.12.2024.
//

import SwiftUI

#if os(macOS)

/// Data row for the transaction on macOS
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct TransactionRow: View {
    private let transactionName: String
    private let transactionAmount: String
    private let displayedCurrency: String
    private let transactionDate: String
    private let categoryName: String
    private let categoryColor: Color
    
    public init(
        transactionName: String,
        transactionAmount: String,
        displayedCurrency: String,
        transactionDate: String,
        categoryName: String,
        categoryColor: Color
    ) {
        self.transactionName = transactionName
        self.transactionAmount = transactionAmount
        self.displayedCurrency = displayedCurrency
        self.transactionDate = transactionDate
        self.categoryName = categoryName
        self.categoryColor = categoryColor
    }
    
    private var firstTwoLettersOfCategory: String {
        return String(categoryName.prefix(2))
    }
    
    public var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 8) {
                HStack {
                    FBadge(
                        label: .string(categoryName),
                        shortenLabel: false,
                        type: .rectangle,
                        style: .outlinedFilled,
                        size: .medium,
                        horizontalSizingMode: .hugContents,
                        color: categoryColor
                    )
                    Spacer()
                }
                HStack {
                    Text(transactionName)
                        .font(.bodyM(weight: .medium))
                        .foregroundStyle(.primaryFont)
                        .singleLineLimit()
                    Spacer()
                }
                HStack(spacing: 4) {
                    Text(transactionAmount)
                        .font(.bodyM(weight: .regular))
                        .foregroundStyle(.primaryFont)
                        .singleLineLimit()
                    Text(displayedCurrency)
                        .font(.bodyM(weight: .regular))
                        .foregroundStyle(.secondaryFont)
                    Spacer()
                }
                HStack {
                    Text(transactionDate)
                        .font(.bodyM(weight: .regular))
                        .foregroundStyle(.secondaryFont)
                    Spacer()
                }
            }
            Divider()
        }
    }
}

/// Data row for the category on macOS
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct CategoryRow: View {
    private let categoryName: String
    private let categoryColor: Color
    
    public init(
        categoryName: String,
        categoryColor: Color
    ) {
        self.categoryName = categoryName
        self.categoryColor = categoryColor
    }

    public var body: some View {
        HStack {
            Ellipse()
                .frame(width: 10, height: 10)
            Text(categoryName)
            Spacer()
        }
        .foregroundColor(categoryColor)
    }
}

#endif
