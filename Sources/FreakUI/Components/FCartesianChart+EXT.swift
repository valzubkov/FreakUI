//
//  FCartesianChart+EXT.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 13.03.2025.
//

import SwiftUI
import Charts

public enum FCartesianChartSize {
    case large
    case medium
    case small
}

extension View {
    /// ViewExtension for convenient usage
    ///
    /// - Parameters:
    ///   - size: ``FCartesianChart``
    ///   - height: ``CGFloat``
    ///   - chartVisibleDomain: ``Int``
    ///   - initialScrollPosition: ``UnitPoint``
    ///   - xAxisMarksValues: ``[String]``
    ///   - showYAxisValues: ``Bool``
    ///   - backgroundColor: ``Color``
    public func fCartesianChart(
        size: FCartesianChartSize,
        height: CGFloat,
        chartVisibleDomain: Int,
        initialScrollPosition: UnitPoint,
        xAxisMarksValues: [String]? = nil,
        showYAxisValues: Bool,
        backgroundColor: Color
    ) -> some View {
        self.modifier(FCartesianChart(
            size: size,
            height: height,
            visibleDomain: chartVisibleDomain,
            initialScrollPosition: initialScrollPosition,
            xAxisLabels: xAxisMarksValues,
            showYAxisValues: showYAxisValues,
            backgroundColor: backgroundColor
        ))
    }
}

/// Chart design for cortesian charts with 3 appearances
public struct FCartesianChart: ViewModifier {
    private let size: FCartesianChartSize
    private let height: CGFloat
    private let visibleDomain: Int
    private let initialScrollPosition: UnitPoint
    private let xAxisLabels: [String]?
    private let showYAxisValues: Bool
    private let backgroundColor: Color
    
    public init(
        size: FCartesianChartSize,
        height: CGFloat,
        visibleDomain: Int,
        initialScrollPosition: UnitPoint,
        xAxisLabels: [String]?,
        showYAxisValues: Bool,
        backgroundColor: Color
    ) {
        self.size = size
        self.height = height
        self.visibleDomain = visibleDomain
        self.initialScrollPosition = initialScrollPosition
        self.xAxisLabels = xAxisLabels
        self.showYAxisValues = showYAxisValues
        self.backgroundColor = backgroundColor
    }
    
    /// Defines the label fint size based on ``FCartesianChartSize``
    /// - Returns: ``Font``
    private func getLabelsFont() -> Font {
        switch size {
        case .large:
            return .captionLG
        case .medium:
            return .captionMD
        case .small:
            return .captionSM
        }
    }
    
    /// Defines corner radius based on ``FCartesianChartSize``
    /// - Returns: ``CGFloat``
    private func getCornerRadius() -> CGFloat {
        switch size {
        case .large:
            return .radiusXS
        case .medium:
            return .radius2XS
        case .small:
            return .radius3XS
        }
    }
    
    /// Defines vertical spacing between labels of the XAxis and lowest YAxis grid line based on ``FCartesianChartSize``
    /// - Returns: ``CGFloat``
    private func getVerticalXLabelSpacing() -> CGFloat {
        switch size {
        case .large:
            return .padding4XS
        case .medium:
            return .paddingFixed1
        case .small:
            return .paddingNone
        }
    }
    
    /// Defines vertical spacing between labels of the YAxis and YAxis grid lines based on ``FCartesianChartSize``
    /// - Returns: ``CGFloat``
    private func getVerticalYLabelSpacing() -> CGFloat {
        switch size {
        case .large:
            return .paddingXS
        case .medium:
            return .paddingS
        case .small:
            return .paddingM
        }
    }
    
    /// Defines horizontal spacing between labels of the YAxis and first XAxis grid line based on ``FCartesianChartSize``
    /// - Returns: ``CGFloat``
    private func getHorizontalYLabelSpacing() -> CGFloat {
        switch size {
        case .large:
            return .padding3XS
        case .medium:
            return .padding4XS
        case .small:
            return .paddingNone
        }
    }
    
    /// Defines spacing between labels of the XAxis and lower side of the chart frame based on ``FCartesianChartSize``
    /// - Returns: ``CGFloat``
    private func getVerticalOffset() -> CGFloat {
        switch size {
        case .large:
            return -10
        case .medium:
            return -6
        case .small:
            return -4
        }
    }
    
    /// Defines spacing between labels of the YAxis and left side of the chart frame based on ``FCartesianChartSize``
    /// - Returns: ``CGFloat``
    private func getHorizontalOffset() -> CGFloat {
        switch size {
        case .large:
            return -10
        case .medium:
            return -8
        case .small:
            return -6
        }
    }
    
    /// Defines width of the grid lines based on ``FCartesianChartSize``
    /// - Returns: ``CGFloat``
    private func getGridLineWidth() -> CGFloat {
        switch size {
        case .large:
            return 0.6
        case .medium:
            return 0.5
        case .small:
            return 0.4
        }
    }
    
    /// Defines dash appearance of the grid lines based on ``FCartesianChartSize``
    /// - Returns: ``CGFloat``
    private func getDash() -> [CGFloat] {
        switch size {
        case .large:
            return [3, 6]
        case .medium:
            return [2, 4]
        case .small:
            return [1, 2]
        }
    }

    public func body(content: Content) -> some View {
        content
            .chartXAxis {
                AxisMarks(values: xAxisLabels ?? []) { _ in
                    AxisGridLine(
                        centered: true,
                        stroke: .init(
                            lineWidth: getGridLineWidth(),
                            lineCap: .round,
                            lineJoin: .round,
                            miterLimit: 4,
                            dash: getDash(),
                            dashPhase: 1
                        )
                    )
                    .foregroundStyle(.secondaryFont.opacity(0.5))
                    
                    AxisTick(
                        centered: true,
                        length: 8,
                        stroke: .init(
                            lineWidth: getGridLineWidth(),
                            lineCap: .round,
                            lineJoin: .round,
                            miterLimit: 4,
                            dash: [2],
                            dashPhase: 2
                        )
                    )
                    .foregroundStyle(.secondaryFont.opacity(0.5))
                    
                    AxisValueLabel(
                        centered: true,
                        anchor: .top,
                        offsetsMarks: true,
                        orientation: .horizontal,
                        horizontalSpacing: 0,
                        verticalSpacing: getVerticalXLabelSpacing()
                    )
                    .offset(x: 0, y: getVerticalOffset())
                    .font(getLabelsFont())
                    .foregroundStyle(.secondaryFont)
                }
            }
            .chartYAxis {
                AxisMarks(position: .leading) { _ in
                    AxisGridLine(
                        centered: true,
                        stroke: .init(
                            lineWidth: getGridLineWidth(),
                            lineCap: .round,
                            lineJoin: .round,
                            miterLimit: 0,
                            dash: [0],
                            dashPhase: 0
                        )
                    )
                    .foregroundStyle(.secondaryFont.opacity(0.3))
                    
                    if showYAxisValues {
                        AxisTick(
                            centered: true,
                            length: 8,
                            stroke: .init(
                                lineWidth: getGridLineWidth(),
                                lineCap: .round,
                                lineJoin: .round,
                                miterLimit: 0,
                                dash: [0],
                                dashPhase: 0
                            )
                        )
                        .foregroundStyle(.secondaryFont.opacity(0.3))
                        
                        AxisValueLabel(
                            centered: true,
                            anchor: .top,
                            offsetsMarks: true,
                            orientation: .horizontal,
                            horizontalSpacing: getHorizontalYLabelSpacing(),
                            verticalSpacing: getVerticalYLabelSpacing()
                        )
                        .offset(x: getHorizontalOffset(), y: 0)
                        .font(getLabelsFont())
                        .foregroundStyle(.secondaryFont)
                    }
                }
            }
            .chartScrollableAxes(.horizontal)
            .defaultScrollAnchor(initialScrollPosition)
            .chartXVisibleDomain(length: visibleDomain)
            .background(backgroundColor)
            .cornerRadius(getCornerRadius())
            .frame(height: height)
    }
}
