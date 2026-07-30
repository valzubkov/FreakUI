//
//  FChartLegendView.swift
//  FreakUI
//

import SwiftUI

struct FChartWithLegend<ChartContent: View>: View {
    let values: [FChartValue]
    let legend: FChartLegend?
    let size: FComponentSize
    let chartContent: ChartContent

    init(
        values: [FChartValue],
        legend: FChartLegend?,
        size: FComponentSize,
        @ViewBuilder chartContent: () -> ChartContent
    ) {
        self.values = values
        self.legend = legend
        self.size = size
        self.chartContent = chartContent()
    }

    @ViewBuilder
    var body: some View {
        if let legend {
            switch legend.placement {
            case .left:
                HStack(alignment: .center, spacing: size.horizontalPadding) {
                    FChartLegendView(values: values, legend: legend, size: size)
                    chartContent
                }
            case .right:
                HStack(alignment: .center, spacing: size.horizontalPadding) {
                    chartContent
                    FChartLegendView(values: values, legend: legend, size: size)
                }
            case .above:
                VStack(spacing: size.verticalPadding) {
                    FChartLegendView(values: values, legend: legend, size: size)
                    chartContent
                }
            case .below:
                VStack(spacing: size.verticalPadding) {
                    chartContent
                    FChartLegendView(values: values, legend: legend, size: size)
                }
            }
        } else {
            chartContent
        }
    }
}

private struct FChartLegendView: View {
    let values: [FChartValue]
    let legend: FChartLegend
    let size: FComponentSize

    var body: some View {
        switch legend.arrangement {
        case .rows:
            VStack(alignment: .leading, spacing: size.compactGap) {
                entries
            }
        case .grid:
            LazyVGrid(
                columns: [GridItem(.adaptive(minimum: size.legendMinimumWidth), alignment: .leading)],
                alignment: .leading,
                spacing: size.compactGap
            ) {
                entries
            }
        }
    }

    @ViewBuilder
    private var entries: some View {
        ForEach(values.filter { $0.value > 0 }) { value in
            ViewThatFits(in: .horizontal) {
                legendEntry(value, showsLabel: true)
                legendEntry(value, showsLabel: false)
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel(value.label)
            .accessibilityValue(formatted(value))
        }
    }

    private func legendEntry(_ value: FChartValue, showsLabel: Bool) -> some View {
        HStack(spacing: size.compactGap) {
            Circle().fill(value.color).frame(width: size.legendDot, height: size.legendDot)
            if showsLabel {
                Text(value.label)
                    .font(size.captionFont)
                    .foregroundStyle(.secondaryFont)
                    .lineLimit(1)
                    .fixedSize(horizontal: true, vertical: false)
            }
            Spacer(minLength: size.compactGap)
            Text(formatted(value))
                .font(size.captionFont)
                .foregroundStyle(.primaryFont)
                .lineLimit(1)
                .fixedSize(horizontal: true, vertical: false)
                .layoutPriority(1)
        }
    }

    private func formatted(_ value: FChartValue) -> String {
        let total = values.reduce(0) { $0 + max(0, $1.value) }
        let percentage = total > 0 ? value.value / total : 0

        return switch legend.value {
        case let .value(format):
            format.string(from: value.value)
        case let .percentage(format):
            format.string(from: percentage)
        case let .valueAndPercentage(valueFormat, percentageFormat):
            "\(valueFormat.string(from: value.value)) · \(percentageFormat.string(from: percentage))"
        }
    }
}

private extension FComponentSize {
    var legendDot: CGFloat {
        switch self {
        case .extraExtraSmall: 6
        case .extraSmall: 7
        case .small: 8
        case .medium: 10
        case .large: 12
        case .extraLarge: 14
        case .extraExtraLarge: 16
        }
    }

    var legendMinimumWidth: CGFloat {
        switch self {
        case .extraExtraSmall: 100
        case .extraSmall: 112
        case .small: 124
        case .medium: 144
        case .large: 168
        case .extraLarge: 192
        case .extraExtraLarge: 220
        }
    }
}
