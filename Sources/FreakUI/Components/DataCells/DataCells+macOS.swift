//
//  DataCells+macOS.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 01.12.2024.
//

import SwiftUI

#if os(macOS)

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
            VStack(spacing: 8) {
                Spacer()
                Text(formattedValue)
                    .font(.bodyXL)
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
        .background(.secondaryBackground)
        .cornerRadius(8, corners: [.all])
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
    
    public var valueAsNumber: NSDecimalNumber {
        NSDecimalNumber(string: value)
    }

    public var formattedValue: String {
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
        .frame(height: 52)
        .background(.secondaryBackground)
        .cornerRadius(8, corners: [.all])
    }
}

#endif
