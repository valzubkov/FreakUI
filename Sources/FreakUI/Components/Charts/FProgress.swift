//
//  FProgress.swift
//  FreakUI
//

import SwiftUI

/// Selects a solid fill or size-derived dashed horizontal progress bar.
public enum FProgressBarStyle: CaseIterable, Sendable, Equatable {
    case filled
    case dashed
}

/// Selects empty or formatted-percentage content for circular progress.
public enum FProgressCenterContent: Sendable {
    case empty
    case percentage(label: String? = nil)
}

/// Displays progress as a horizontal bar or circular ring.
///
/// Bar-only sizing lives inside `.bar(...)`, so circular progress cannot
/// receive a meaningless horizontal sizing option.
///
/// ```swift
/// FProgress(
///     value: 42,
///     total: 100,
///     accessibilityLabel: "Goal progress",
///     presentation: .bar(
///         style: .dashed,
///         horizontalSizingMode: .fixed(240)
///     )
/// )
/// ```
public enum FProgressPresentation: Sendable {
    case bar(
        style: FProgressBarStyle = .filled,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer
    )
    case circular(center: FProgressCenterContent = .empty)
}

/// Singular progress from one current value toward one total.
public struct FProgress: View {
    private let value: Double
    private let total: Double
    private let accessibilityLabel: String
    private let presentation: FProgressPresentation
    private let size: FComponentSize
    private let color: Color
    private let trackColor: Color

    /// Creates one normalized progress visualization from a value and total.
    public init(
        value: Double,
        total: Double,
        accessibilityLabel: String,
        presentation: FProgressPresentation = .bar(),
        size: FComponentSize = .medium,
        color: Color = .primaryAccent,
        trackColor: Color = .secondaryBackground
    ) {
        self.value = value
        self.total = total
        self.accessibilityLabel = accessibilityLabel
        self.presentation = presentation
        self.size = size
        self.color = color
        self.trackColor = trackColor
    }

    public var body: some View {
        Group {
            switch presentation {
            case let .bar(style, horizontalSizingMode):
                bar(style: style, horizontalSizingMode: horizontalSizingMode)
            case let .circular(center): circular(center: center)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityLabel)
        .accessibilityValue(FNumberFormat.percentage.string(from: Double(progress)))
    }

    private func bar(
        style: FProgressBarStyle,
        horizontalSizingMode: FHorizontalSizingMode
    ) -> some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                Capsule().fill(trackColor)
                if style == .filled {
                    Capsule().fill(color).frame(width: geometry.size.width * progress)
                } else {
                    dashedFill(width: geometry.size.width * progress)
                }
            }
        }
        .frame(
            width: isHug(horizontalSizingMode) ? size.progressIntrinsicWidth : nil,
            height: size.progressThickness
        )
        .fHorizontalSizing(horizontalSizingMode)
    }

    @ViewBuilder
    private func dashedFill(width: CGFloat) -> some View {
        if width > 0 {
            let gap = size.progressSegmentGap
            let targetLength = size.progressSegmentLength
            let count = max(1, Int((width + gap) / (targetLength + gap)))
            let segmentWidth = max(0, (width - gap * CGFloat(count - 1)) / CGFloat(count))

            HStack(spacing: gap) {
                ForEach(0..<count, id: \.self) { _ in
                    Capsule()
                        .fill(color)
                        .frame(width: segmentWidth, height: size.progressThickness)
                }
            }
            .frame(width: width, alignment: .leading)
        }
    }

    private func circular(center: FProgressCenterContent) -> some View {
        ZStack {
            Circle().stroke(trackColor, lineWidth: size.progressStroke)
            Circle()
                .trim(from: 0, to: progress)
                .stroke(color, style: StrokeStyle(lineWidth: size.progressStroke, lineCap: .round))
                .rotationEffect(.degrees(-90))
            switch center {
            case .empty:
                EmptyView()
            case let .percentage(label):
                VStack(spacing: size.compactGap) {
                    Text(FNumberFormat.percentage.string(from: Double(progress))).font(size.numberFont)
                    if let label { Text(label).font(size.captionFont).foregroundStyle(.secondaryFont) }
                }
            }
        }
        .frame(width: size.progressDiameter, height: size.progressDiameter)
    }

    private var progress: CGFloat {
        CGFloat(FChartMath.normalizedProgress(value: value, total: total))
    }

    private func isHug(_ horizontalSizingMode: FHorizontalSizingMode) -> Bool {
        if case .hugContents = horizontalSizingMode { return true }
        return false
    }
}

/// Compares a current value with a goal, including shortfall and overflow states.
public struct FGoalProgress: View {
    private let value: Double
    private let goal: Double
    private let accessibilityLabel: String
    private let size: FComponentSize
    private let horizontalSizingMode: FHorizontalSizingMode
    private let baseColor: Color
    private let comparisonColor: Color
    private let shortfallColor: Color
    private let markerColor: Color
    private let trackColor: Color

    /// Creates goal progress that visualizes shortfall or overflow around the goal boundary.
    public init(
        value: Double,
        goal: Double,
        accessibilityLabel: String,
        size: FComponentSize = .medium,
        horizontalSizingMode: FHorizontalSizingMode = .fillContainer,
        baseColor: Color = .primaryAccent,
        comparisonColor: Color = .primaryRed,
        shortfallColor: Color = .secondaryFont,
        markerColor: Color = .primaryFont,
        trackColor: Color = .secondaryBackground
    ) {
        self.value = value
        self.goal = goal
        self.accessibilityLabel = accessibilityLabel
        self.size = size
        self.horizontalSizingMode = horizontalSizingMode
        self.baseColor = baseColor
        self.comparisonColor = comparisonColor
        self.shortfallColor = shortfallColor
        self.markerColor = markerColor
        self.trackColor = trackColor
    }

    public var body: some View {
        GeometryReader { geometry in
            let scale = max(max(goal, value), 1)
            let goalX = geometry.size.width * CGFloat(max(goal, 0) / scale)
            let currentX = geometry.size.width * CGFloat(max(value, 0) / scale)
            let markerX = value < goal ? currentX : goalX

            ZStack(alignment: .leading) {
                Capsule().fill(trackColor)
                Capsule().fill(baseColor).frame(width: min(goalX, currentX))

                if value < goal {
                    Path { path in
                        path.move(to: CGPoint(x: currentX, y: geometry.size.height / 2))
                        path.addLine(to: CGPoint(x: goalX, y: geometry.size.height / 2))
                    }
                    .stroke(
                        shortfallColor,
                        style: StrokeStyle(lineWidth: size.progressThickness, lineCap: .butt, dash: size.progressDash)
                    )
                } else if value > goal {
                    Rectangle()
                        .fill(comparisonColor)
                        .frame(width: max(0, currentX - goalX), height: size.progressThickness)
                        .offset(x: goalX)
                }

                Capsule()
                    .fill(markerColor)
                    .frame(width: size.progressMarkerWidth, height: size.progressThickness + 4)
                    .offset(x: max(0, markerX - size.progressMarkerWidth / 2))
            }
        }
        .frame(width: isHug ? size.progressIntrinsicWidth : nil, height: size.progressThickness + 4)
        .fHorizontalSizing(horizontalSizingMode)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityLabel)
        .accessibilityValue(
            "\(FNumberFormat.decimal.string(from: value)) of \(FNumberFormat.decimal.string(from: goal))"
        )
    }

    private var isHug: Bool {
        if case .hugContents = horizontalSizingMode { return true }
        return false
    }
}

private extension FComponentSize {
    var progressThickness: CGFloat {
        switch self {
        case .extraExtraSmall: 4
        case .extraSmall: 6
        case .small: 8
        case .medium: 10
        case .large: 12
        case .extraLarge: 14
        case .extraExtraLarge: 16
        }
    }

    var progressStroke: CGFloat { max(3, progressThickness / 2) }

    var progressDiameter: CGFloat {
        switch self {
        case .extraExtraSmall: 48
        case .extraSmall: 60
        case .small: 72
        case .medium: 92
        case .large: 116
        case .extraLarge: 144
        case .extraExtraLarge: 176
        }
    }

    var progressIntrinsicWidth: CGFloat {
        switch self {
        case .extraExtraSmall: 96
        case .extraSmall: 112
        case .small: 128
        case .medium: 160
        case .large: 192
        case .extraLarge: 224
        case .extraExtraLarge: 256
        }
    }

    var progressDash: [CGFloat] {
        [progressSegmentLength, progressSegmentGap]
    }

    var progressSegmentLength: CGFloat { max(2, progressThickness * 0.75) }
    var progressSegmentGap: CGFloat { max(2, progressThickness * 0.45) }

    var progressMarkerWidth: CGFloat { max(2, progressThickness * 0.25) }
}
