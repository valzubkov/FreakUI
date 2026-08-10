//
//  FChartModels.swift
//  FreakUI
//

import SwiftUI

/// A labeled numeric value and color shared by FreakUI proportion and pie charts.
public struct FChartValue: Identifiable, Sendable {
    /// Stable identity for collection rendering.
    public let id: UUID
    /// Category text shown in a legend and used for accessibility.
    public let label: String
    /// Numeric magnitude represented by the chart.
    public let value: Double
    /// Color assigned to this chart value.
    public let color: Color

    /// Creates one identifiable chart value used by legends and chart components.
    public init(id: UUID = UUID(), label: String, value: Double, color: Color) {
        self.id = id
        self.label = label
        self.value = value
        self.color = color
    }
}

/// Arranges chart legend entries as full-width rows or a wrapping grid.
public enum FChartLegendArrangement: CaseIterable, Sendable {
    case rows
    case grid
}

/// Places a chart legend relative to its chart.
public enum FChartLegendPlacement: CaseIterable, Sendable {
    case right
    case left
    case below
    case above
}

/// Selects the numeric information displayed by a chart legend.
public enum FChartLegendValue: Sendable {
    case value(format: FNumberFormat)
    case percentage(format: FNumberFormat)
    case valueAndPercentage(
        valueFormat: FNumberFormat,
        percentageFormat: FNumberFormat
    )
}

/// Configures a visible FreakUI chart legend.
///
/// Arrangement and placement are explicit so a legend never changes layout
/// based on undocumented automatic behavior.
///
/// ```swift
/// FChartLegend(
///     arrangement: .grid,
///     placement: .below,
///     value: .valueAndPercentage(
///         valueFormat: .integer,
///         percentageFormat: .percentage
///     )
/// )
/// ```
public struct FChartLegend: Sendable {
    /// Row or wrapping-grid entry arrangement.
    public let arrangement: FChartLegendArrangement
    /// Position relative to the chart.
    public let placement: FChartLegendPlacement
    /// Required numeric content and its formats.
    public let value: FChartLegendValue

    /// Creates an explicit legend layout and numeric presentation.
    public init(
        arrangement: FChartLegendArrangement,
        placement: FChartLegendPlacement,
        value: FChartLegendValue
    ) {
        self.arrangement = arrangement
        self.placement = placement
        self.value = value
    }
}
