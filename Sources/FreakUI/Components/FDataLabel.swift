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

extension FDataLabelSize: CaseIterable {
    public static var allCases: [FDataLabelSize] = [
        .large,
        .medium,
        .small
    ]
    
    public var displayName: String {
        switch self {
        case .large:
            return "Large"
        case .medium:
            return "Medium"
        case .small:
            return "Small"
        }
    }
}

public enum FDataLabelAlignment {
    case left
    case right
}

extension FDataLabelAlignment: CaseIterable {
    public static var allCases: [FDataLabelAlignment] = [
        .left,
        .right,
    ]
    
    public var displayName: String {
        switch self {
        case .left:
            return "Left"
        case .right:
            return "Right"
        }
    }
}

/// Data label with 2 types and 12 appearances
///
/// ``FDataLabelSize``:
/// - large, medium, small
///
/// ``FDataLabelAlignment``:
/// - left, right
///
/// ```swift
/// FDataLabel(
///    value: .int(12),
///    shortenValue: false,
///    size: .large,
///    withLabel: true,
///    label: "Label",
///    icon: "arrow.up.forward",
///    iconColor: .green,
///    valueColor: .primaryAccent,
///    alignment: .left
/// )
///```
public struct FDataLabel: View {
    private let value: FValueType
    private let shortenValue: Bool
    private let size: FDataLabelSize
    
    private let withLabel: Bool
    private let label: String
    
    private let icon: String?
    private let iconColor: Color?
    
    private let valueColor: Color
    private let alignment: FDataLabelAlignment
    
    public init(
        value: FValueType,
        shortenValue: Bool,
        size: FDataLabelSize,
        withLabel: Bool,
        label: String,
        icon: String? = nil,
        iconColor: Color? = nil,
        valueColor: Color,
        alignment: FDataLabelAlignment
    ) {
        self.value = value
        self.shortenValue = shortenValue
        self.size = size
        self.withLabel = withLabel
        self.label = label
        self.icon = icon
        self.iconColor = iconColor
        self.valueColor = valueColor
        self.alignment = alignment
    }
    
    /// Defines an appropriate value type for value based on ``FValueType``
    /// - Returns: ``String``
    private func getValue() -> String {
        if shortenValue {
            return value.formattedValue()
        }
        return value.plainValue()
    }
    
    /// Defines the value font size based on ``FDataLabelSize``
    /// - Returns: ``Font``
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
    
    /// Defines the icon font size based on ``FDataLabelSize``
    /// - Returns: ``Font``
    private func getIconFont() -> Font {
        switch size {
        case .small:
            return .titleXS
        case .medium:
            return .titleMD
        case .large:
            return .titleLG
        }
    }
    
    /// Defines the label font size based on ``FDataLabelSize``
    /// - Returns: ``Font``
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
    
    /// Defines the padding size between the icon, label and caption based on ``FDataLabelSize``
    /// - Returns: ``Font``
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
            HStack(alignment: .center, spacing: getLabelPadding()) {
                if let icon, let iconColor {
                    Image(systemName: icon)
                        .font(getIconFont())
                        .foregroundStyle(iconColor)
                }
                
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
            }
        case .right:
            HStack(alignment: .center, spacing: getLabelPadding()) {
                HStack(alignment: .firstTextBaseline, spacing: getLabelPadding()) {
                    if withLabel {
                        Text(label)
                            .font(getLabelFont())
                            .foregroundStyle(.secondaryFont)
                    }

                    Text("\(getValue())")
                        .font(getValueFont())
                        .foregroundStyle(valueColor)
                }
                
                if let icon, let iconColor {
                    Image(systemName: icon)
                        .font(getIconFont())
                        .foregroundStyle(iconColor)
                }
            }
            
        }
    }

    public var body: some View {
        content
    }
}
