//
//  Formatters.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 13.07.2024.
//

import Foundation
import SwiftUI

/// A locale-aware date format used by FreakUI components and client code.
///
/// Pass a preset such as `.dayMonthYear`, or construct a format with explicit
/// locale, calendar, and time zone values when deterministic output is needed.
public struct FDateFormat: Sendable {
    /// The supported date-field combinations.
    public enum Style: CaseIterable, Sendable, Equatable {
        case numericDayMonth
        case dayMonth
        case dayMonthYear
        case weekdayDayMonth
        case monthYear
        case weekday
        case abbreviatedMonth
        case fullMonth
    }

    /// Date fields included in the output.
    public let style: Style
    /// Locale used for localized ordering and names.
    public let locale: Locale
    /// Calendar used to interpret the date.
    public let calendar: Calendar
    /// Time zone used to interpret the date.
    public let timeZone: TimeZone

    /// Creates a date format with explicit localization context.
    public init(
        _ style: Style,
        locale: Locale = .current,
        calendar: Calendar = .current,
        timeZone: TimeZone = .current
    ) {
        self.style = style
        self.locale = locale
        self.calendar = calendar
        self.timeZone = timeZone
    }

    /// Numeric day and month fields.
    public static var numericDayMonth: Self { .init(.numericDayMonth) }
    /// Day and abbreviated month fields.
    public static var dayMonth: Self { .init(.dayMonth) }
    /// Day, abbreviated month, and year fields.
    public static var dayMonthYear: Self { .init(.dayMonthYear) }
    /// Full weekday, day, and abbreviated month fields.
    public static var weekdayDayMonth: Self { .init(.weekdayDayMonth) }
    /// Full month and year fields.
    public static var monthYear: Self { .init(.monthYear) }
    /// Full weekday field.
    public static var weekday: Self { .init(.weekday) }
    /// Abbreviated month field.
    public static var abbreviatedMonth: Self { .init(.abbreviatedMonth) }
    /// Full month field.
    public static var fullMonth: Self { .init(.fullMonth) }

    /// Formats a date using this format's locale, calendar, and time zone.
    public func string(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = locale
        formatter.calendar = calendar
        formatter.timeZone = timeZone
        formatter.setLocalizedDateFormatFromTemplate(template)
        return formatter.string(from: date)
    }

    private var template: String {
        switch style {
        case .numericDayMonth: "ddMM"
        case .dayMonth: "dMMM"
        case .dayMonthYear: "dMMMy"
        case .weekdayDayMonth: "EEEEdMMM"
        case .monthYear: "MMMMy"
        case .weekday: "EEEE"
        case .abbreviatedMonth: "MMM"
        case .fullMonth: "MMMM"
        }
    }
}

/// A locale-aware time format used by FreakUI components and client code.
public struct FTimeFormat: Sendable {
    /// The supported time-field combinations.
    public enum Style: CaseIterable, Sendable, Equatable {
        case hourMinute
        case hourMinuteSecond
    }

    /// Time fields included in the output.
    public let style: Style
    /// Locale used for localized time conventions.
    public let locale: Locale
    /// Calendar used to interpret the time.
    public let calendar: Calendar
    /// Time zone used to interpret the time.
    public let timeZone: TimeZone

    /// Creates a time format with explicit localization context.
    public init(
        _ style: Style,
        locale: Locale = .current,
        calendar: Calendar = .current,
        timeZone: TimeZone = .current
    ) {
        self.style = style
        self.locale = locale
        self.calendar = calendar
        self.timeZone = timeZone
    }

    /// Locale-appropriate hour and minute fields.
    public static var hourMinute: Self { .init(.hourMinute) }
    /// Locale-appropriate hour, minute, and second fields.
    public static var hourMinuteSecond: Self { .init(.hourMinuteSecond) }

    /// Formats a date's time using this format's locale, calendar, and time zone.
    public func string(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = locale
        formatter.calendar = calendar
        formatter.timeZone = timeZone
        formatter.setLocalizedDateFormatFromTemplate(style == .hourMinute ? "jm" : "jms")
        return formatter.string(from: date)
    }
}

/// A positional, locale-aware duration format.
public struct FDurationFormat: Sendable {
    /// The supported positional duration-field combinations.
    public enum Style: CaseIterable, Sendable, Equatable {
        case minutesSeconds
        case hoursMinutes
        case hoursMinutesSeconds
    }

    /// Positional duration fields included in the output.
    public let style: Style
    /// Locale used by the formatter.
    public let locale: Locale
    /// Calendar used by the formatter.
    public let calendar: Calendar
    /// Time zone used by the formatter calendar.
    public let timeZone: TimeZone

    /// Creates a positional duration format with explicit localization context.
    public init(
        _ style: Style,
        locale: Locale = .current,
        calendar: Calendar = .current,
        timeZone: TimeZone = .current
    ) {
        self.style = style
        self.locale = locale
        self.calendar = calendar
        self.timeZone = timeZone
    }

    /// Positional minutes and seconds.
    public static var minutesSeconds: Self { .init(.minutesSeconds) }
    /// Positional hours and minutes.
    public static var hoursMinutes: Self { .init(.hoursMinutes) }
    /// Positional hours, minutes, and seconds.
    public static var hoursMinutesSeconds: Self { .init(.hoursMinutesSeconds) }

    /// Formats a duration expressed in seconds.
    public func string(from duration: TimeInterval) -> String {
        let formatter = DateComponentsFormatter()
        var configuredCalendar = calendar
        configuredCalendar.locale = locale
        configuredCalendar.timeZone = timeZone
        formatter.calendar = configuredCalendar
        formatter.unitsStyle = .positional
        formatter.zeroFormattingBehavior = .pad
        formatter.allowedUnits = allowedUnits
        return formatter.string(from: max(0, duration)) ?? ""
    }

    private var allowedUnits: NSCalendar.Unit {
        switch style {
        case .minutesSeconds: [.minute, .second]
        case .hoursMinutes: [.hour, .minute]
        case .hoursMinutesSeconds: [.hour, .minute, .second]
        }
    }
}

/// Controls numeric formatting, parsing, and numeric text bindings.
///
/// ```swift
/// let amount = FNumberFormat(
///     minimumFractionDigits: 2,
///     maximumFractionDigits: 2,
///     sign: .standard,
///     notation: .standard
/// )
/// amount.string(from: 1240.5) // Locale-aware output
/// ```
public struct FNumberFormat: Sendable {
    /// Selects decimal or percentage formatting.
    public enum Style: CaseIterable, Sendable, Equatable {
        case decimal
        case percentage
    }

    /// Controls whether positive numbers receive an explicit plus sign.
    public enum Sign: CaseIterable, Sendable, Equatable {
        case standard
        case always
    }

    /// Selects standard output or `K` and `M` compact suffixes.
    public enum Notation: CaseIterable, Sendable, Equatable {
        case standard
        case compact
    }

    /// Decimal or percentage interpretation.
    public let style: Style
    /// Minimum number of fractional digits.
    public let minimumFractionDigits: Int
    /// Maximum number of fractional digits.
    public let maximumFractionDigits: Int
    /// Whether localized grouping separators are emitted.
    public let usesGroupingSeparator: Bool
    /// Positive-sign policy.
    public let sign: Sign
    /// Standard or compact output notation.
    public let notation: Notation
    /// Locale used for formatting and parsing.
    public let locale: Locale

    /// Creates a number format that shares one contract for display and parsing.
    public init(
        style: Style = .decimal,
        minimumFractionDigits: Int = 0,
        maximumFractionDigits: Int = 2,
        usesGroupingSeparator: Bool = true,
        sign: Sign = .standard,
        notation: Notation = .standard,
        locale: Locale = .current
    ) {
        assert(minimumFractionDigits >= 0)
        assert(maximumFractionDigits >= minimumFractionDigits)

        self.style = style
        self.minimumFractionDigits = max(0, minimumFractionDigits)
        self.maximumFractionDigits = max(self.minimumFractionDigits, maximumFractionDigits)
        self.usesGroupingSeparator = usesGroupingSeparator
        self.sign = sign
        self.notation = notation
        self.locale = locale
    }

    /// Grouped decimal output without fractional digits.
    public static var integer: Self {
        .init(maximumFractionDigits: 0)
    }

    /// Grouped decimal output with up to two fractional digits.
    public static var decimal: Self {
        .init(maximumFractionDigits: 2)
    }

    /// Grouped decimal output with up to one fractional digit.
    public static var oneDecimal: Self {
        .init(maximumFractionDigits: 1)
    }

    /// Grouped decimal output with up to two fractional digits.
    public static var twoDecimals: Self {
        .init(maximumFractionDigits: 2)
    }

    /// Integer output that includes a sign for positive values.
    public static var signedInteger: Self {
        .init(maximumFractionDigits: 0, sign: .always)
    }

    /// Decimal output that includes a sign for positive values.
    public static var signedDecimal: Self {
        .init(maximumFractionDigits: 2, sign: .always)
    }

    /// Compact decimal output using `K` and `M` suffixes.
    public static var compact: Self {
        .init(maximumFractionDigits: 2, notation: .compact)
    }

    /// Percentage output without fractional digits.
    public static var percentage: Self {
        .init(style: .percentage, maximumFractionDigits: 0)
    }

    /// Formats an integer.
    public func string(from value: Int) -> String {
        string(from: NSNumber(value: value), fallback: String(value))
    }

    /// Formats a floating-point number.
    public func string(from value: Double) -> String {
        string(from: NSNumber(value: value), fallback: String(value))
    }

    /// Formats a decimal number.
    public func string(from value: Decimal) -> String {
        let number = NSDecimalNumber(decimal: value)
        return string(from: number, fallback: number.stringValue)
    }

    /// Parses localized text as a `Double`, returning `nil` when parsing fails.
    public func double(from text: String) -> Double? {
        numberFormatter.number(from: text)?.doubleValue
    }

    /// Parses localized text as an `Int`, returning `nil` when parsing fails.
    public func integer(from text: String) -> Int? {
        numberFormatter.number(from: text)?.intValue
    }

    /// Parses localized text as a `Decimal`, returning `nil` when parsing fails.
    public func decimal(from text: String) -> Decimal? {
        numberFormatter.number(from: text)?.decimalValue
    }

    /// Creates a locale-aware text binding for a `Double` value.
    @MainActor
    public func textBinding(for value: Binding<Double>) -> Binding<String> {
        Binding(
            get: { string(from: value.wrappedValue) },
            set: { text in
                if let parsed = double(from: text) {
                    value.wrappedValue = parsed
                }
            }
        )
    }

    /// Creates a locale-aware text binding for an `Int` value.
    @MainActor
    public func textBinding(for value: Binding<Int>) -> Binding<String> {
        Binding(
            get: { string(from: value.wrappedValue) },
            set: { text in
                if let parsed = integer(from: text) {
                    value.wrappedValue = parsed
                }
            }
        )
    }

    /// Creates a locale-aware text binding for a `Decimal` value.
    @MainActor
    public func textBinding(for value: Binding<Decimal>) -> Binding<String> {
        Binding(
            get: { string(from: value.wrappedValue) },
            set: { text in
                if let parsed = decimal(from: text) {
                    value.wrappedValue = parsed
                }
            }
        )
    }

    private func string(from number: NSNumber, fallback: String) -> String {
        let (displayNumber, suffix) = compacted(number)
        return (numberFormatter.string(from: displayNumber) ?? fallback) + suffix
    }

    private func compacted(_ number: NSNumber) -> (NSNumber, String) {
        guard notation == .compact else { return (number, "") }

        let absoluteValue = abs(number.doubleValue)
        if absoluteValue >= 1_000_000 {
            return (NSNumber(value: number.doubleValue / 1_000_000), " M")
        }
        if absoluteValue >= 1_000 {
            return (NSNumber(value: number.doubleValue / 1_000), " K")
        }
        return (number, "")
    }

    private var numberFormatter: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.locale = locale
        formatter.numberStyle = style == .percentage ? .percent : .decimal
        formatter.minimumFractionDigits = minimumFractionDigits
        formatter.maximumFractionDigits = maximumFractionDigits
        formatter.usesGroupingSeparator = usesGroupingSeparator
        formatter.positivePrefix = sign == .always ? "+" : ""
        return formatter
    }
}

public extension Decimal {
    /// The decimal represented as a `Double`.
    var doubleValue: Double {
        NSDecimalNumber(decimal: self).doubleValue
    }
}
