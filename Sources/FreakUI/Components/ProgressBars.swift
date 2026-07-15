//
//  ProgressBars.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 15.12.2024.
//

import SwiftUI

/// Progress bar that reflects multiple values and shows their differience
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct DynamicProgressBar: View {
    private let value: Double
    private let plan: Double
    private let baseColor: Color
    private let excessiveColor: Color
    private let insufficientColor: Color
    private let markerColor: Color
    private let backgroundColor: Color
    
    public init(
        value: Double,
        plan: Double,
        baseColor: Color,
        excessiveColor: Color,
        insufficientColor: Color,
        markerColor: Color,
        backgroundColor: Color
    ) {
        self.value = value
        self.plan = plan
        self.baseColor = baseColor
        self.excessiveColor = excessiveColor
        self.insufficientColor = insufficientColor
        self.markerColor = markerColor
        self.backgroundColor = backgroundColor
    }

    private var isExcessive: Bool {
        value > plan
    }
    
    private var isInsufficient: Bool {
        value < plan
    }

    private var normalizedValue: Double {
        min(value, plan)
    }

    private var excessiveValue: Double {
        max(0, value - plan)
    }
    
    private var insufficientValue: Double {
        max(0, plan - value)
    }

    public var body: some View {
        GeometryReader { geometry in
            Rectangle()
                .fill(backgroundColor)
                .overlay {
                    HStack(spacing: 4) {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(baseColor)
                            .frame(
                                width: plan > 0 ? CGFloat(normalizedValue / plan) * geometry.size.width : 0
                            )
                        
                        Ellipse()
                            .frame(width: 10, height: 10)
                            .foregroundStyle(markerColor)

                        if isExcessive {
                            RoundedRectangle(cornerRadius: 4)
                                .foregroundColor(excessiveColor)
                                .frame(
                                    width: plan > 0 ? CGFloat(excessiveValue / plan) * geometry.size.width : 0
                                )
                        }

                        if isInsufficient {
                            DashedProgressShape(progress: 1)
                                .stroke(style: StrokeStyle(
                                    lineWidth: 5,
                                    lineCap: .butt,
                                    lineJoin: .miter,
                                    miterLimit: 10,
                                    dash: [2],
                                    dashPhase: 2
                                ))
                                .foregroundColor(insufficientColor)
                                .frame(
                                    width: plan > 0 ? CGFloat(insufficientValue / plan) * geometry.size.width : 0
                                )
                        }
                    }
                }
        }
        .cornerRadius(4)
    }
}

/// Progress bar with two values
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct ProgressBarDouble: View {
    private let value1: Double
    private let value1Color: Color
    private let value2: Double
    private let value2Color: Color
    private let total: Double
    private let backgroundColor: Color
    
    public init(
        value1: Double,
        value1Color: Color,
        value2: Double,
        value2Color: Color,
        total: Double,
        backgroundColor: Color
    ) {
        self.value1 = value1
        self.value1Color = value1Color
        self.value2 = value2
        self.value2Color = value2Color
        self.total = total
        self.backgroundColor = backgroundColor
    }
    
    public var body: some View {
        GeometryReader { geometry in
            HStack(spacing: 0) {
                Rectangle()
                    .fill(value1Color)
                    .frame(width: total > 0 ? CGFloat(value1 / total) * geometry.size.width : 0, height: geometry.size.height)
                
                Rectangle()
                    .fill(value2Color)
                    .frame(width: total > 0 ? CGFloat(value2 / total) * geometry.size.width : 0, height: geometry.size.height)
                
                Rectangle()
                    .fill(backgroundColor)
                    .frame(width: total > 0 ? CGFloat((total - value1 - value2) / total) * geometry.size.width : 0, height: geometry.size.height)
            }
        }
        .cornerRadius(2)
    }
}

/// Progress bar with a single value
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct ProgressBarSingle: View {
    private let value1: Double
    private let value1Color: Color
    private let total: Double
    private let backgroundColor: Color
    
    public init(
        value1: Double,
        value1Color: Color,
        total: Double,
        backgroundColor: Color
    ) {
        self.value1 = value1
        self.value1Color = value1Color
        self.total = total
        self.backgroundColor = backgroundColor
    }
    
    public var body: some View {
        GeometryReader { geometry in
            HStack(spacing: 0) {
                Rectangle()
                    .fill(value1Color)
                    .frame(width: total > 0 ? CGFloat(value1 / total) * geometry.size.width : 0, height: geometry.size.height)
                
                Rectangle()
                    .fill(backgroundColor)
                    .frame(width: total > 0 ? CGFloat((total - value1) / total) * geometry.size.width : 0, height: geometry.size.height)
            }
        }
        .cornerRadius(2)
    }
}

/// Progress bar with the dashed value
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct ProgressBarSingleDashed: View {
    private let value1: Double
    private let value1Color: Color
    private let total: Double
    private let backgroundColor: Color
    private let dashLength: CGFloat
    private let dashGap: CGFloat
    private let cornerRadius: CGFloat
    
    public init(
        value1: Double,
        value1Color: Color,
        total: Double,
        backgroundColor: Color,
        dashLength: CGFloat,
        dashGap: CGFloat,
        cornerRadius: CGFloat
    ) {
        self.value1 = value1
        self.value1Color = value1Color
        self.total = total
        self.backgroundColor = backgroundColor
        self.dashLength = dashLength
        self.dashGap = dashGap
        self.cornerRadius = cornerRadius
    }
    
    private func adjustedProgress(for progress: Double, in width: CGFloat) -> Double {
        let dashLength: CGFloat = dashLength
        let gapLength: CGFloat = dashGap
        let totalDashLength = dashLength + gapLength

        let totalProgressWidth = width * CGFloat(progress)
        let numberOfFullDashes = floor(totalProgressWidth / totalDashLength)

        let adjustedProgressWidth = numberOfFullDashes * totalDashLength
        return Double(adjustedProgressWidth / width)
    }

    public var body: some View {
        GeometryReader { geometry in
            ZStack {
                Rectangle()
                    .fill(backgroundColor)
                    .frame(width: geometry.size.width, height: geometry.size.height)

                DashedProgressShape(progress: adjustedProgress(for: value1 / total, in: geometry.size.width))
                    .stroke(style: StrokeStyle(lineWidth: geometry.size.height, dash: [dashLength, dashGap]))
                    .foregroundColor(value1Color)
                    .frame(width: geometry.size.width, height: geometry.size.height)
            }
        }
        .cornerRadius(cornerRadius)
    }
}

/// Shape for the `ProgressBarSingleDashed`
///
///  > Warning:
/// This object is expected to be deprecated in the future, use with caution. Migration instructions will be provided in the release notes.
public struct DashedProgressShape: Shape {
    private let progress: Double
    
    public init(
        progress: Double
    ) {
        self.progress = progress
    }

    public func path(in rect: CGRect) -> Path {
        var path = Path()

        let progressWidth = rect.width * CGFloat(progress)
        path.move(to: CGPoint(x: 0, y: rect.midY))
        path.addLine(to: CGPoint(x: progressWidth, y: rect.midY))

        return path
    }
}

/// Circle progress bar
///
///  > Important:
/// This object is expected to be updated and restructured in the future, use with caution.
public struct ProgressBarCircle: View {
    private let progress: CGFloat
    
    public init(
        progress: CGFloat
    ) {
        self.progress = progress
    }

    public var body: some View {
        ZStack {
            Circle()
                .stroke(lineWidth: 6)
                .opacity(0.3)
                .foregroundColor(.accentColor)

            Circle()
                .trim(from: 0.0, to: progress)
                .stroke(style: StrokeStyle(lineWidth: 6, lineCap: .round, lineJoin: .round))
                .foregroundColor(.accentColor)
                .rotationEffect(Angle(degrees: 270.0))
        }
    }
}

/// Circle progress bar, that accepts the percent as a value
///
///  > Important:
/// This object is expected to be updated and restructured in the future, use with caution.
public struct ProgressBarCirclePercentage: View {
    private let title: String
    private let percentage: Double
    private let diameter: CGFloat
    private let lineWidth: CGFloat
    
    public init(
        title: String,
        percentage: Double,
        diameter: CGFloat,
        lineWidth: CGFloat
    ) {
        self.title = title
        self.percentage = percentage
        self.diameter = diameter
        self.lineWidth = lineWidth
    }
    
    private var percentageText: String {
        String(format: "%.1f%%", percentage)
    }

    public var body: some View {
        ZStack {
            Circle()
                .stroke(lineWidth: lineWidth)
                .opacity(0.3)
                .foregroundColor(.primaryAccent.opacity(0.3))
                .frame(width: diameter, height: diameter)
            
            VStack(alignment: .center, spacing: 4) {
                Text(percentageText)
                    .font(.number4XL(weight: .semibold))
                    .foregroundColor(.primaryFont)
                Text(title)
                    .font(.labelM(weight: .regular))
                    .foregroundStyle(.secondaryFont)
            }

            Circle()
                .trim(from: 0.0, to: CGFloat(percentage / 100.0))
                .stroke(style: StrokeStyle(lineWidth: lineWidth, lineCap: .square, lineJoin: .round))
                .foregroundColor(.primaryAccent)
                .rotationEffect(Angle(degrees: 270.0))
                .frame(width: diameter, height: diameter)
        }
        .frame(width: diameter + lineWidth, height: diameter + lineWidth)
    }
}



