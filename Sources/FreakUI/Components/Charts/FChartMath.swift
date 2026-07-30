//
//  FChartMath.swift
//  FreakUI
//

import Foundation

enum FChartMath {
    static func normalizedProgress(value: Double, total: Double) -> Double {
        guard total > 0 else { return 0 }
        return min(max(value / total, 0), 1)
    }

    static func proportionWidths(
        values: [Double],
        total: Double,
        availableWidth: Double,
        gap: Double
    ) -> [Double] {
        let positive = values.filter { $0 > 0 }
        let visualTotal = max(total, positive.reduce(0, +), 1)
        let gapTotal = gap * Double(max(0, positive.count - 1))
        let distributableWidth = max(0, availableWidth - gapTotal)
        return positive.map { distributableWidth * ($0 / visualTotal) }
    }
}
