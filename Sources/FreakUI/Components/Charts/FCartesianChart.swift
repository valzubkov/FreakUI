//
//  FCartesianChart.swift
//  FreakUI
//

import Charts
import SwiftUI

/// Defines how much of a categorical, numeric, or temporal x-domain is visible while scrolling.
public enum FCartesianVisibleDomain: Sendable {
    case categories(Int)
    case numeric(Double)
    case duration(TimeInterval)
}

/// Selects the initial horizontal chart position.
public enum FCartesianInitialPosition: CaseIterable, Sendable {
    case left
    case center
    case right
}

/// Disables scrolling or enables horizontal scrolling with an explicit visible domain.
public enum FCartesianScrolling: Sendable {
    case disabled
    case horizontal(
        visibleDomain: FCartesianVisibleDomain,
        initialPosition: FCartesianInitialPosition = .left
    )
}

/// Selects whether an axis shows values, grid lines, both, or neither.
public enum FCartesianAxisAppearance: CaseIterable, Sendable, Equatable {
    case hidden
    case values
    case grid
    case valuesAndGrid
}

/// Selects solid or size-derived dashed chart grid lines.
public enum FCartesianGridLineStyle: CaseIterable, Sendable {
    case solid
    case dashed
}

/// Places x-axis content above or below the plot.
public enum FCartesianXAxisPlacement: CaseIterable, Sendable, Equatable {
    case above
    case below
}

/// Places y-axis content on the left or right of the plot.
public enum FCartesianYAxisPlacement: CaseIterable, Sendable, Equatable {
    case left
    case right
}

public extension View {
    /// Styles a client-owned Swift Charts plot using system-generated axis values.
    ///
    /// FreakUI owns plot sizing, axes, scrolling, and surface treatment. The
    /// client continues to own marks, symbols, annotations, series, and scales.
    ///
    /// ```swift
    /// Chart(entries) { entry in
    ///     BarMark(
    ///         x: .value("Date", entry.date),
    ///         y: .value("Amount", entry.amount)
    ///     )
    /// }
    /// .fCartesianChart(
    ///     scrolling: .horizontal(
    ///         visibleDomain: .duration(60 * 60 * 24 * 7),
    ///         initialPosition: .right
    ///     )
    /// )
    /// ```
    func fCartesianChart(
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        verticalSizingMode: FVerticalSizingMode = .fixed(280),
        scrolling: FCartesianScrolling,
        xAxisAppearance: FCartesianAxisAppearance = .valuesAndGrid,
        xAxisPlacement: FCartesianXAxisPlacement = .below,
        xGridLineStyle: FCartesianGridLineStyle = .dashed,
        yAxisAppearance: FCartesianAxisAppearance = .valuesAndGrid,
        yAxisPlacement: FCartesianYAxisPlacement = .left,
        yGridLineStyle: FCartesianGridLineStyle = .solid,
        axisValueColor: Color? = nil,
        tickColor: Color? = nil,
        gridLineColor: Color? = nil,
        appearance: FSurfaceAppearance = .filled
    ) -> some View {
        modifier(
            FCartesianChartModifier<String, Double>(
                size: size,
                horizontalSizingMode: horizontalSizingMode,
                verticalSizingMode: verticalSizingMode,
                scrolling: scrolling,
                xValues: nil,
                xAxisAppearance: xAxisAppearance,
                xAxisPlacement: xAxisPlacement,
                xGridLineStyle: xGridLineStyle,
                yValues: nil,
                yAxisAppearance: yAxisAppearance,
                yAxisPlacement: yAxisPlacement,
                yGridLineStyle: yGridLineStyle,
                axisValueColor: axisValueColor,
                tickColor: tickColor,
                gridLineColor: gridLineColor,
                appearance: appearance
            )
        )
    }

    /// Styles a client-owned plot using exact client-supplied x-axis values
    /// and system-generated y-axis values.
    func fCartesianChart<XValue: Plottable>(
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        verticalSizingMode: FVerticalSizingMode = .fixed(280),
        scrolling: FCartesianScrolling,
        xAxisValues: [XValue],
        xAxisAppearance: FCartesianAxisAppearance = .valuesAndGrid,
        xAxisPlacement: FCartesianXAxisPlacement = .below,
        xGridLineStyle: FCartesianGridLineStyle = .dashed,
        yAxisAppearance: FCartesianAxisAppearance = .valuesAndGrid,
        yAxisPlacement: FCartesianYAxisPlacement = .left,
        yGridLineStyle: FCartesianGridLineStyle = .solid,
        axisValueColor: Color? = nil,
        tickColor: Color? = nil,
        gridLineColor: Color? = nil,
        appearance: FSurfaceAppearance = .filled
    ) -> some View {
        modifier(
            FCartesianChartModifier<XValue, Double>(
                size: size,
                horizontalSizingMode: horizontalSizingMode,
                verticalSizingMode: verticalSizingMode,
                scrolling: scrolling,
                xValues: xAxisValues,
                xAxisAppearance: xAxisAppearance,
                xAxisPlacement: xAxisPlacement,
                xGridLineStyle: xGridLineStyle,
                yValues: nil,
                yAxisAppearance: yAxisAppearance,
                yAxisPlacement: yAxisPlacement,
                yGridLineStyle: yGridLineStyle,
                axisValueColor: axisValueColor,
                tickColor: tickColor,
                gridLineColor: gridLineColor,
                appearance: appearance
            )
        )
    }

    /// Styles a client-owned plot using exact client-supplied values for both axes.
    func fCartesianChart<XValue: Plottable, YValue: Plottable>(
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        verticalSizingMode: FVerticalSizingMode = .fixed(280),
        scrolling: FCartesianScrolling,
        xAxisValues: [XValue],
        xAxisAppearance: FCartesianAxisAppearance = .valuesAndGrid,
        xAxisPlacement: FCartesianXAxisPlacement = .below,
        xGridLineStyle: FCartesianGridLineStyle = .dashed,
        yAxisValues: [YValue],
        yAxisAppearance: FCartesianAxisAppearance = .valuesAndGrid,
        yAxisPlacement: FCartesianYAxisPlacement = .left,
        yGridLineStyle: FCartesianGridLineStyle = .solid,
        axisValueColor: Color? = nil,
        tickColor: Color? = nil,
        gridLineColor: Color? = nil,
        appearance: FSurfaceAppearance = .filled
    ) -> some View {
        modifier(
            FCartesianChartModifier(
                size: size,
                horizontalSizingMode: horizontalSizingMode,
                verticalSizingMode: verticalSizingMode,
                scrolling: scrolling,
                xValues: xAxisValues,
                xAxisAppearance: xAxisAppearance,
                xAxisPlacement: xAxisPlacement,
                xGridLineStyle: xGridLineStyle,
                yValues: yAxisValues,
                yAxisAppearance: yAxisAppearance,
                yAxisPlacement: yAxisPlacement,
                yGridLineStyle: yGridLineStyle,
                axisValueColor: axisValueColor,
                tickColor: tickColor,
                gridLineColor: gridLineColor,
                appearance: appearance
            )
        )
    }
}

private struct FCartesianChartModifier<XValue: Plottable, YValue: Plottable>: ViewModifier {
    let size: FComponentSize
    let horizontalSizingMode: FHorizontalSizingMode
    let verticalSizingMode: FVerticalSizingMode
    let scrolling: FCartesianScrolling
    let xValues: [XValue]?
    let xAxisAppearance: FCartesianAxisAppearance
    let xAxisPlacement: FCartesianXAxisPlacement
    let xGridLineStyle: FCartesianGridLineStyle
    let yValues: [YValue]?
    let yAxisAppearance: FCartesianAxisAppearance
    let yAxisPlacement: FCartesianYAxisPlacement
    let yGridLineStyle: FCartesianGridLineStyle
    let axisValueColor: Color?
    let tickColor: Color?
    let gridLineColor: Color?
    let appearance: FSurfaceAppearance

    func body(content: Content) -> some View {
        content
            .modifier(
                FCartesianXAxisModifier(
                    values: xValues,
                    appearance: xAxisAppearance,
                    placement: xAxisPlacement,
                    gridLineStyle: xGridLineStyle,
                    size: size,
                    valueColor: axisValueColor ?? .secondaryFont,
                    tickColor: tickColor ?? .secondaryFont.opacity(0.5),
                    gridLineColor: gridLineColor ?? .tertiaryFont.opacity(0.5)
                )
            )
            .modifier(
                FCartesianYAxisModifier(
                    values: yValues,
                    appearance: yAxisAppearance,
                    placement: yAxisPlacement,
                    gridLineStyle: yGridLineStyle,
                    size: size,
                    valueColor: axisValueColor ?? .secondaryFont,
                    tickColor: tickColor ?? .secondaryFont.opacity(0.5),
                    gridLineColor: gridLineColor ?? .tertiaryFont.opacity(0.5)
                )
            )
            .modifier(FCartesianScrollingModifier(scrolling: scrolling))
            .padding(.horizontal, size.horizontalPadding)
            .padding(.vertical, size.verticalPadding)
            .frame(
                width: isHorizontalHug ? size.cartesianIntrinsicWidth : nil,
                height: isVerticalHug ? size.cartesianIntrinsicHeight : nil
            )
            .fSizing(horizontal: horizontalSizingMode, vertical: verticalSizingMode)
            .fSurface(appearance, cornerRadius: size.cornerRadius)
    }

    private var isHorizontalHug: Bool {
        if case .hugContents = horizontalSizingMode { return true }
        return false
    }

    private var isVerticalHug: Bool {
        if case .hugContents = verticalSizingMode { return true }
        return false
    }
}

private struct FCartesianXAxisModifier<Value: Plottable>: ViewModifier {
    let values: [Value]?
    let appearance: FCartesianAxisAppearance
    let placement: FCartesianXAxisPlacement
    let gridLineStyle: FCartesianGridLineStyle
    let size: FComponentSize
    let valueColor: Color
    let tickColor: Color
    let gridLineColor: Color

    func body(content: Content) -> some View {
        content.chartXAxis {
            if appearance != .hidden {
                if let values {
                    AxisMarks(position: placement.axisPosition, values: values) { _ in marks }
                } else {
                    AxisMarks(position: placement.axisPosition) { _ in marks }
                }
            }
        }
    }

    @AxisMarkBuilder
    private var marks: some AxisMark {
        if appearance.showsGrid {
            AxisGridLine(stroke: gridLineStyle.stroke(size: size)).foregroundStyle(gridLineColor)
        }
        if appearance.showsValues {
            AxisTick(stroke: StrokeStyle(lineWidth: size.cartesianLineWidth)).foregroundStyle(tickColor)
            AxisValueLabel().font(size.captionFont).foregroundStyle(valueColor)
        }
    }
}

private struct FCartesianYAxisModifier<Value: Plottable>: ViewModifier {
    let values: [Value]?
    let appearance: FCartesianAxisAppearance
    let placement: FCartesianYAxisPlacement
    let gridLineStyle: FCartesianGridLineStyle
    let size: FComponentSize
    let valueColor: Color
    let tickColor: Color
    let gridLineColor: Color

    func body(content: Content) -> some View {
        content.chartYAxis {
            if appearance != .hidden {
                if let values {
                    AxisMarks(position: placement.axisPosition, values: values) { _ in marks }
                } else {
                    AxisMarks(position: placement.axisPosition) { _ in marks }
                }
            }
        }
    }

    @AxisMarkBuilder
    private var marks: some AxisMark {
        if appearance.showsGrid {
            AxisGridLine(stroke: gridLineStyle.stroke(size: size)).foregroundStyle(gridLineColor)
        }
        if appearance.showsValues {
            AxisTick(stroke: StrokeStyle(lineWidth: size.cartesianLineWidth)).foregroundStyle(tickColor)
            AxisValueLabel().font(size.captionFont).foregroundStyle(valueColor)
        }
    }
}

private struct FCartesianScrollingModifier: ViewModifier {
    let scrolling: FCartesianScrolling

    @ViewBuilder
    func body(content: Content) -> some View {
        switch scrolling {
        case .disabled:
            content
        case let .horizontal(domain, initialPosition):
            switch domain {
            case let .categories(length):
                content
                    .chartScrollableAxes(.horizontal)
                    .chartXVisibleDomain(length: max(1, length))
                    .defaultScrollAnchor(initialPosition.unitPoint)
            case let .numeric(length):
                content
                    .chartScrollableAxes(.horizontal)
                    .chartXVisibleDomain(length: max(.leastNonzeroMagnitude, length))
                    .defaultScrollAnchor(initialPosition.unitPoint)
            case let .duration(length):
                content
                    .chartScrollableAxes(.horizontal)
                    .chartXVisibleDomain(length: max(.leastNonzeroMagnitude, length))
                    .defaultScrollAnchor(initialPosition.unitPoint)
            }
        }
    }
}

private extension FCartesianAxisAppearance {
    var showsValues: Bool { self == .values || self == .valuesAndGrid }
    var showsGrid: Bool { self == .grid || self == .valuesAndGrid }
}

private extension FCartesianGridLineStyle {
    func stroke(size: FComponentSize) -> StrokeStyle {
        switch self {
        case .solid: StrokeStyle(lineWidth: size.cartesianLineWidth)
        case .dashed: StrokeStyle(lineWidth: size.cartesianLineWidth, dash: size.cartesianDash)
        }
    }
}

private extension FCartesianXAxisPlacement {
    var axisPosition: AxisMarkPosition { self == .above ? .top : .bottom }
}

private extension FCartesianYAxisPlacement {
    var axisPosition: AxisMarkPosition { self == .left ? .leading : .trailing }
}

private extension FCartesianInitialPosition {
    var unitPoint: UnitPoint {
        switch self {
        case .left: .leading
        case .center: .center
        case .right: .trailing
        }
    }
}

private extension FComponentSize {
    var cartesianLineWidth: CGFloat {
        switch self {
        case .extraExtraSmall: 0.3
        case .extraSmall: 0.35
        case .small: 0.4
        case .medium: 0.5
        case .large: 0.6
        case .extraLarge: 0.7
        case .extraExtraLarge: 0.8
        }
    }

    var cartesianDash: [CGFloat] {
        let unit = max(1, cartesianLineWidth * 4)
        return [unit, unit * 2]
    }

    var cartesianIntrinsicWidth: CGFloat {
        switch self {
        case .extraExtraSmall: 220
        case .extraSmall: 240
        case .small: 260
        case .medium: 300
        case .large: 340
        case .extraLarge: 380
        case .extraExtraLarge: 420
        }
    }

    var cartesianIntrinsicHeight: CGFloat { cartesianIntrinsicWidth * 0.65 }
}
