//
//  FDataLabel.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 15.12.2024.
//

import SwiftUI

public enum FDataLabelSize {
    case large
    case medium
    case small
}

public enum FDataLabelAlignment {
    case left
    case right
}

public struct FDataLabel: View {
    private let value: FValueType
    private let shortenValue: Bool
    private let size: FDataLabelSize
    
    private let withLabel: Bool
    private let label: String
    
    private let valueColor: Color
    private let alignment: FDataLabelAlignment
    
    public init(
        value: FValueType,
        shortenValue: Bool,
        size: FDataLabelSize,
        withLabel: Bool,
        label: String,
        valueColor: Color,
        alignment: FDataLabelAlignment
    ) {
        self.value = value
        self.shortenValue = shortenValue
        self.size = size
        self.withLabel = withLabel
        self.label = label
        self.valueColor = valueColor
        self.alignment = alignment
    }
    
    private func getValue() -> String {
        if shortenValue {
            return value.formattedValue()
        }
        return value.plainValue()
    }
    
    private func getValueFont() -> Font {
        switch size {
        case .small:
            return .numberMD
        case .medium:
            return .numberLG
        case .large:
            return .numberXL
        }
    }
    
    private func getLabelFont() -> Font {
        switch size {
        case .small:
            return .bodySM
        case .medium:
            return .bodyMD
        case .large:
            return .bodyLG
        }
    }
    
    private func getLabelPadding() -> CGFloat {
        switch size {
        case .large:
            return 8
        case .medium:
            return 6
        case .small:
            return 4
        }
    }

    @ViewBuilder
    private var content: some View {
        switch alignment {
        case .left:
            HStack(alignment: .firstTextBaseline, spacing: getLabelPadding()) {
                Text("\(getValue())")
                    .font(getValueFont())
                    .foregroundStyle(valueColor)

                if withLabel {
                    Text(label)
                        .font(getLabelFont())
                        .foregroundStyle(.secondaryFont)
                }
            }
        case .right:
            HStack(alignment: .firstTextBaseline, spacing: getLabelPadding()) {
                if withLabel {
                    Text(label)
                        .font(getLabelFont())
                        .foregroundStyle(.secondaryFont)
                }

                Text("\(getValue())")
                    .font(.numberLG)
                    .foregroundStyle(valueColor)
            }
        }
    }

    public var body: some View {
        content
    }
}
