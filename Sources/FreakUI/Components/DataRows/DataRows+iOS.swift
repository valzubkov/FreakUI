//
//  DataRows+iOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 01.12.2024.
//

import SwiftUI

#if os(iOS)

/// Data row for the transaction on iOS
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
        categoryColor: Color)
    {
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
        VStack(spacing: 8) {
            HStack(spacing: 8) {
                FBadge(
                    label: .string(firstTwoLettersOfCategory),
                    shortenLabel: true,
                    type: .circle,
                    style: .outlinedFilled,
                    size: .medium,
                    horizontalSizingMode: .hugContents,
                    color: categoryColor
                )
                VStack(alignment: .leading, spacing: 8) {
                    Text(transactionName)
                        .font(.bodyM(weight: .medium))
                        .foregroundStyle(.primaryFont)
                        .singleLineLimit()
                    
                    Text(transactionDate)
                        .font(.bodyM(weight: .regular))
                        .foregroundStyle(.secondaryFont)
                    
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 8) {
                    Text(transactionAmount)
                        .font(.bodyM(weight: .regular))
                        .foregroundStyle(.primaryFont)
                        .singleLineLimit()
                    Text(displayedCurrency)
                        .font(.bodyM(weight: .regular))
                        .foregroundStyle(.secondaryFont)
                    
                }
            }
            
            Divider()
        }
        .paddings(left: 0, right: 0, top: 4, bottom: 0)
    }
}

/// Data row for the category on iOS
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
        }
        .foregroundStyle(categoryColor)
    }
}

#endif
