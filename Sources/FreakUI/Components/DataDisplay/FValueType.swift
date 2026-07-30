//
//  FValueType.swift
//  FreakUI
//

import Foundation

/// A strongly typed value that FreakUI data components can display.
///
/// Formatting belongs to the value, so every component renders the same source
/// consistently without `Any`, force casts, or component-specific shorten flags.
public enum FValueType: Sendable {
    case int(Int, format: FNumberFormat = .integer)
    case double(Double, format: FNumberFormat = .oneDecimal)
    case decimal(Decimal, format: FNumberFormat = .oneDecimal)
    case string(String)
    case date(Date, format: FDateFormat = .dayMonth)
    case time(Date, format: FTimeFormat = .hourMinute)
    case duration(TimeInterval, format: FDurationFormat = .hoursMinutes)

    /// The value formatted for presentation.
    public var formattedValue: String {
        switch self {
        case let .int(value, format):
            format.string(from: value)
        case let .double(value, format):
            format.string(from: value)
        case let .decimal(value, format):
            format.string(from: value)
        case let .string(value):
            value
        case let .date(value, format):
            format.string(from: value)
        case let .time(value, format):
            format.string(from: value)
        case let .duration(value, format):
            format.string(from: value)
        }
    }
}
