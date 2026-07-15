//
//  DataRows.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 22.10.2024.
//

import SwiftUI

public enum ValueType {
    case int
    case double
    case string
    case date
}

/// Deprecated, use ``FDataRow`` instead
public struct DataRowSpaced: View {
    private let type: ValueType
    private let value: Any
    private let label: String
    
    public init(
        type: ValueType,
        value: Any,
        label: String
    ) {
        self.type = type
        self.value = value
        self.label = label
    }
    
    private func formattedValue() -> String {
        switch type {
        case .int:
            return "\(value as! Int)"
        case .double:
            return NumberFormatter.basicDouble.string(for: value as! Double) ?? ""
        case .string:
            return value as! String
        case .date:
            return DateFormatter.weekdayOnly.string(from: value as! Date)
        }
    }
    
    public var body: some View {
        VStack {
            HStack {
                Text(label)
                    .font(.bodyM(weight: .regular))
                    .foregroundStyle(.secondaryFont)
                Spacer()
                Text(formattedValue())
                    .font(.numberS(weight: .semibold))
            }
            .singleLineLimit()
        }
    }
}

/// Data row for the financial balance
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct BalanceRow: View {
    private let name: String
    private let earnings: String
    private let spendings: String
    private let savings: String
    private let displayedEarningsCurrency: String
    private let displayedSpendingsCurrency: String
    private let displayedSavingsCurrency: String
    
    public init(
        name: String,
        earnings: String,
        spendings: String,
        savings: String,
        displayedEarningsCurrency: String,
        displayedSpendingsCurrency: String,
        displayedSavingsCurrency: String
    ) {
        self.name = name
        self.earnings = earnings
        self.spendings = spendings
        self.savings = savings
        self.displayedEarningsCurrency = displayedEarningsCurrency
        self.displayedSpendingsCurrency = displayedSpendingsCurrency
        self.displayedSavingsCurrency = displayedSavingsCurrency
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .firstTextBaseline) {
                Text(name)
                    .font(.bodyL(weight: .medium))
                    .foregroundColor(.primaryFont)
                    .singleLineLimit()
                Spacer()
            }
            
            HStack(spacing: 6) {
//                TableDataCell(
//                    value: earnings,
//                    label: "Earned",
//                    currencyLabel: displayedEarningsCurrency
//                )
//                TableDataCell(
//                    value: spendings,
//                    label: "Spent",
//                    currencyLabel: displayedSpendingsCurrency
//                )
//                TableDataCell(
//                    value: savings,
//                    label: "Saved",
//                    currencyLabel: displayedSavingsCurrency
//                )
            }
        }
    }
}
