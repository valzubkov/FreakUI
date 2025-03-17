//
//  DataCells.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 13.07.2024.
//

import SwiftUI

public enum ValueType {
    case int
    case double
    case string
    case date
}

public enum ComponentSize {
    case small
    case regular
    case medium
    case large
}

public struct DataCell: View {
    private let type: ValueType
    private let value: Any
    
    private let size: ComponentSize
    private let width: CGFloat
    private let height: CGFloat
    
    private let label: String
    private let backgroundColor: Color
    private let valueColor: Color
    private let labelColor: Color
    private let cornerRadius: CGFloat
    
    public init(
        type: ValueType,
        value: Any,
        size: ComponentSize,
        width: CGFloat,
        height: CGFloat,
        label: String,
        backgroundColor: Color,
        valueColor: Color,
        labelColor: Color,
        cornerRadius: CGFloat
    ) {
        self.type = type
        self.value = value
        self.size = size
        self.width = width
        self.height = height
        self.label = label
        self.backgroundColor = backgroundColor
        self.valueColor = valueColor
        self.labelColor = labelColor
        self.cornerRadius = cornerRadius
    }
    
    private func getFormattedValue() -> String {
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
    
    private func getValueFont() -> Font {
        switch size {
        case .small:
            return .numberXS
        case .regular:
            return .numberSM
        case .medium:
            return .numberMD
        case .large:
            return .numberMD
        }
    }
    
    private func getCaptionFont() -> Font {
        switch size {
        case .small:
            return .captionSM
        case .regular:
            return .captionMD
        case .medium:
            return .captionMD
        case .large:
            return .captionLG
        }
    }
    
    public var body: some View {
        VStack(spacing: 2) {
            Text(getFormattedValue())
                .font(getValueFont())
                .foregroundStyle(valueColor)
                .singleLineLimit()
            Text(label)
                .font(getCaptionFont())
                .foregroundColor(labelColor)
        }
        .frame(width: width, height: height)
        .background(backgroundColor)
        .cornerRadius(cornerRadius)
    }
}

public struct DataCellHorizontallySpaced: View {
    private let type: ValueType
    private let value: Any
    
    private let size: ComponentSize
    private let height: CGFloat
    
    private let label: String
    private let backgroundColor: Color
    private let valueColor: Color
    private let labelColor: Color
    private let cornerRadius: CGFloat
    
    public init(
        type: ValueType,
        value: Any,
        size: ComponentSize,
        height: CGFloat,
        label: String,
        backgroundColor: Color,
        valueColor: Color,
        labelColor: Color,
        cornerRadius: CGFloat
    ) {
        self.type = type
        self.value = value
        self.size = size
        self.height = height
        self.label = label
        self.backgroundColor = backgroundColor
        self.valueColor = valueColor
        self.labelColor = labelColor
        self.cornerRadius = cornerRadius
    }
    
    private func getFormattedValue() -> String {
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
    
    private func getValueFont() -> Font {
        switch size {
        case .small:
            return .numberXS
        case .regular:
            return .numberSM
        case .medium:
            return .numberMD
        case .large:
            return .numberMD
        }
    }
    
    private func getCaptionFont() -> Font {
        switch size {
        case .small:
            return .captionSM
        case .regular:
            return .captionMD
        case .medium:
            return .captionMD
        case .large:
            return .captionLG
        }
    }
    
    public var body: some View {
        HStack(alignment: .center) {
            Spacer()
            VStack(spacing: 2) {
                Text(getFormattedValue())
                    .font(getValueFont())
                    .foregroundStyle(valueColor)
                    .singleLineLimit()
                Text(label)
                    .font(getCaptionFont())
                    .foregroundColor(labelColor)
            }
            Spacer()
        }
        .frame(height: height)
        .background(backgroundColor)
        .cornerRadius(cornerRadius)
    }
}

public struct DataCellFullySpaced: View {
    private let type: ValueType
    private let value: Any
    
    private let size: ComponentSize
    
    private let label: String
    private let backgroundColor: Color
    private let valueColor: Color
    private let labelColor: Color
    private let cornerRadius: CGFloat
    
    public init(
        type: ValueType,
        value: Any,
        size: ComponentSize,
        label: String,
        backgroundColor: Color,
        valueColor: Color,
        labelColor: Color,
        cornerRadius: CGFloat
    ) {
        self.type = type
        self.value = value
        self.size = size
        self.label = label
        self.backgroundColor = backgroundColor
        self.valueColor = valueColor
        self.labelColor = labelColor
        self.cornerRadius = cornerRadius
    }
    
    private func getFormattedValue() -> String {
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
    
    private func getValueFont() -> Font {
        switch size {
        case .small:
            return .numberXS
        case .regular:
            return .numberSM
        case .medium:
            return .numberSM
        case .large:
            return .numberMD
        }
    }
    
    private func getCaptionFont() -> Font {
        switch size {
        case .small:
            return .captionSM
        case .regular:
            return .captionMD
        case .medium:
            return .captionMD
        case .large:
            return .captionLG
        }
    }
    
    public var body: some View {
        HStack(alignment: .center) {
            Spacer()
            VStack(spacing: 4) {
                Spacer()
                Text(getFormattedValue())
                    .font(getValueFont())
                    .foregroundStyle(valueColor)
                    .singleLineLimit()
                Text(label)
                    .font(getCaptionFont())
                    .foregroundColor(labelColor)
                Spacer()
            }
            Spacer()
        }
        .background(backgroundColor)
        .cornerRadius(cornerRadius)
    }
}


