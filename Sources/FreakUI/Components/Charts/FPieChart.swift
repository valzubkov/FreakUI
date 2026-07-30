//
//  FPieChart.swift
//  FreakUI
//

import Charts
import SwiftUI

/// Selects hidden, formatted-value, or formatted-percentage sector annotations.
public enum FPieChartSectorAnnotations: Sendable {
    case hidden
    case value(format: FNumberFormat)
    case percentage(format: FNumberFormat)
}

/// Leaves a donut center empty or displays its formatted total and label.
public enum FPieChartDonutCenter: Sendable {
    case empty
    case total(label: String, format: FNumberFormat)
}

/// Selects a filled pie or a hollow donut with valid center content.
public enum FPieChartPresentation: Sendable {
    case pie
    case donut(center: FPieChartDonutCenter = .empty)
}

/// A display-only pie or donut chart with explicit annotations and legend layout.
public struct FPieChart: View {
    private let values: [FChartValue]
    private let presentation: FPieChartPresentation
    private let annotations: FPieChartSectorAnnotations
    private let legend: FChartLegend?
    private let size: FComponentSize

    /// Creates a pie or donut chart from positive chart values and explicit legend choices.
    public init(
        values: [FChartValue],
        presentation: FPieChartPresentation = .pie,
        annotations: FPieChartSectorAnnotations = .hidden,
        legend: FChartLegend? = nil,
        size: FComponentSize = .medium
    ) {
        self.values = values
        self.presentation = presentation
        self.annotations = annotations
        self.legend = legend
        self.size = size
    }

    public var body: some View {
        FChartWithLegend(values: positiveValues, legend: legend, size: size) {
            ZStack {
                Chart(positiveValues) { value in
                    SectorMark(
                        angle: .value("Value", value.value),
                        innerRadius: isDonut ? .ratio(0.58) : .ratio(0),
                        angularInset: 1
                    )
                    .foregroundStyle(value.color)
                    .annotation(position: .overlay) {
                        if shouldShowAnnotation(value) {
                            Text(annotationText(value))
                                .font(size.captionFont)
                                .foregroundStyle(.primaryInvertedFont)
                                .lineLimit(1)
                                .minimumScaleFactor(0.7)
                        }
                    }
                }
                .chartLegend(.hidden)

                if case let .donut(center) = presentation {
                    donutCenterView(center)
                }
            }
            .frame(width: size.pieDiameter, height: size.pieDiameter)
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel(isDonut ? "Donut chart" : "Pie chart")
    }

    @ViewBuilder
    private func donutCenterView(_ center: FPieChartDonutCenter) -> some View {
        switch center {
        case .empty:
            EmptyView()
        case let .total(label, format):
            VStack(spacing: size.compactGap) {
                Text(format.string(from: total)).font(size.numberFont).lineLimit(1).minimumScaleFactor(0.7)
                Text(label).font(size.captionFont).foregroundStyle(.secondaryFont).lineLimit(1)
            }
            .frame(width: size.pieDiameter * 0.45)
        }
    }

    private func shouldShowAnnotation(_ value: FChartValue) -> Bool {
        guard total > 0 else { return false }
        if case .hidden = annotations { return false }
        return value.value / total >= 0.08
    }

    private func annotationText(_ value: FChartValue) -> String {
        switch annotations {
        case .hidden: ""
        case let .value(format): format.string(from: value.value)
        case let .percentage(format):
            format.string(from: value.value / max(total, .leastNonzeroMagnitude))
        }
    }

    private var positiveValues: [FChartValue] { values.filter { $0.value > 0 } }
    private var total: Double { positiveValues.reduce(0) { $0 + $1.value } }

    private var isDonut: Bool {
        if case .donut = presentation { return true }
        return false
    }
}

private extension FComponentSize {
    var pieDiameter: CGFloat {
        switch self {
        case .extraExtraSmall: 104
        case .extraSmall: 120
        case .small: 144
        case .medium: 176
        case .large: 208
        case .extraLarge: 240
        case .extraExtraLarge: 280
        }
    }
}
