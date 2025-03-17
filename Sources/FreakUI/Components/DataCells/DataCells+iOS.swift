//
//  DataCells+iOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 01.12.2024.
//

import SwiftUI

#if os(iOS)

public struct TopTableDataCell: View {
    private let value: String
    private let label: String
    private let currencyLabel: String
    
    public init(
        value: String,
        label: String,
        currencyLabel: String
    ) {
        self.value = value
        self.label = label
        self.currencyLabel = currencyLabel
    }
    
    private var valueAsNumber: NSDecimalNumber {
        NSDecimalNumber(string: value)
    }

    private var formattedValue: String {
        let valueAsDouble = valueAsNumber.doubleValue
        if valueAsDouble >= 1_000_000 {
            return Formatter.annotationValueInMillions.string(from: valueAsNumber as NSNumber) ?? value
        } else if valueAsDouble >= 1_000 {
            return Formatter.annotationValueInThousands.string(from: valueAsNumber as NSNumber) ?? value
        } else {
            return Formatter.annotationValue.string(from: valueAsNumber as NSNumber) ?? value
        }
    }
    
    public var body: some View {
        HStack {
            Spacer()
            VStack(spacing: 6) {
                Spacer()
                Text(formattedValue)
                    .font(.bodyLG)
                    .foregroundStyle(.primaryAccent)
                    .singleLineLimit()
                HStack(alignment: .center, spacing: 4) {
                    Text(currencyLabel)
                        .font(.bodyMD)
                        .foregroundStyle(.primaryFont)
                    Text(label)
                        .font(.bodyMD)
                        .foregroundStyle(.secondaryFont)
                }
                Spacer()
            }
            Spacer()
        }
        .frame(height: 68)
        .background(.tertiaryBackground)
        .cornerRadius(8, corners: .allCorners)
    }
}

public struct TableDataCell: View {
    private let value: String
    private let label: String
    private let currencyLabel: String
    
    public init(
        value: String,
        label: String,
        currencyLabel: String
    ) {
        self.value = value
        self.label = label
        self.currencyLabel = currencyLabel
    }
    
    private var valueAsNumber: NSDecimalNumber {
        NSDecimalNumber(string: value)
    }

    private var formattedValue: String {
        let valueAsDouble = valueAsNumber.doubleValue
        if valueAsDouble >= 1_000_000 {
            return Formatter.annotationValueInMillions.string(from: valueAsNumber as NSNumber) ?? value
        } else if valueAsDouble >= 1_000 {
            return Formatter.annotationValueInThousands.string(from: valueAsNumber as NSNumber) ?? value
        } else {
            return Formatter.annotationValue.string(from: valueAsNumber as NSNumber) ?? value
        }
    }
    
    public var body: some View {
        HStack {
            Spacer()
            VStack(spacing: 4) {
                Spacer()
                Text(formattedValue)
                    .font(.bodyMD)
                    .foregroundStyle(valueAsNumber.doubleValue >= 0 ? .primaryAccent : .redFont)
                    .singleLineLimit()
                HStack(alignment: .center, spacing: 4) {
                    Text(currencyLabel)
                        .font(.bodySM)
                        .foregroundStyle(.primaryFont)
                    Text(label)
                        .font(.bodySM)
                        .foregroundStyle(.secondaryFont)
                }
                Spacer()
            }
            Spacer()
        }
        .frame(height: 48)
        .background(.tertiaryBackground)
        .cornerRadius(4, corners: .allCorners)
    }
}

#endif
