//
//  FProportionBar.swift
//  FreakUI
//

import SwiftUI

/// Selects contiguous segments or size-derived gaps between positive values.
public enum FProportionBarSpacing: CaseIterable, Sendable, Equatable {
    case none
    case standard
}

/// A multi-value proportion bar with optional shared chart legend.
public struct FProportionBar: View {
    private let values: [FChartValue]
    private let total: Double
    private let legend: FChartLegend?
    private let spacing: FProportionBarSpacing
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let trackColor: Color

    /// Creates a multi-value bar whose positive values are measured against a total.
    public init(
        values: [FChartValue],
        total: Double,
        legend: FChartLegend? = nil,
        spacing: FProportionBarSpacing = .standard,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        trackColor: Color = .secondaryBackground
    ) {
        self.values = values
        self.total = total
        self.legend = legend
        self.spacing = spacing
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.trackColor = trackColor
    }

    public var body: some View {
        FChartWithLegend(values: positiveValues, legend: legend, size: size) {
            bar
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Proportions")
    }

    private var bar: some View {
        GeometryReader { geometry in
            let gap = spacing == .standard ? size.proportionGap : 0
            let widths = FChartMath.proportionWidths(
                values: positiveValues.map(\.value),
                total: total,
                availableWidth: Double(geometry.size.width),
                gap: Double(gap)
            )

            HStack(spacing: gap) {
                ForEach(Array(zip(positiveValues, widths)), id: \.0.id) { value, width in
                    Rectangle()
                        .fill(value.color)
                        .frame(width: CGFloat(width))
                        .accessibilityLabel(value.label)
                        .accessibilityValue(String(value.value))
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(trackColor)
            .clipShape(RoundedRectangle(cornerRadius: size.proportionRadius))
        }
        .frame(width: isHug ? size.proportionIntrinsicWidth : nil, height: size.proportionThickness)
        .fHorizontalSizing(horizontalSizingMode)
    }

    private var positiveValues: [FChartValue] { values.filter { $0.value > 0 } }

    private var isHug: Bool {
        if case .hugContents = horizontalSizingMode { return true }
        return false
    }
}

private extension FComponentSize {
    var proportionThickness: CGFloat {
        switch self {
        case .extraExtraSmall: 8
        case .extraSmall: 10
        case .small: 12
        case .medium: 16
        case .large: 20
        case .extraLarge: 24
        case .extraExtraLarge: 28
        }
    }

    var proportionRadius: CGFloat { proportionThickness / 2 }
    var proportionGap: CGFloat { max(2, proportionThickness * 0.2) }
    var proportionIntrinsicWidth: CGFloat { proportionThickness * 12 }
}
