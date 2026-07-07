//
//  FValueType.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 15.03.2025.
//

import SwiftUI

public enum FValueType {
    case int(Int)
    case signedInt(Int)
    case double(Double)
    case signedDouble(Double)
    case twoDigitsDouble(Double)
    case decimal(Decimal)
    case signedDecimal(Decimal)
    case twoDigitsDecimal(Decimal)
    case string(String)
    case date(Date)

    public func plainValue() -> String {
        switch self {
        case let .int(number):
            return "\(number)"

        case let .signedInt(number):
            return NumberFormatter.signedInt.string(
                from: NSNumber(value: number)
            ) ?? "\(number)"

        case let .double(number):
            return NumberFormatter.basicDouble.string(
                from: NSNumber(value: number)
            ) ?? "\(number)"

        case let .signedDouble(number):
            return NumberFormatter.signedDouble.string(
                from: NSNumber(value: number)
            ) ?? "\(number)"

        case let .twoDigitsDouble(number):
            return NumberFormatter.twoDigitsDouble.string(
                from: NSNumber(value: number)
            ) ?? "\(number)"

        case let .decimal(number):
            let value = NSDecimalNumber(decimal: number)

            return NumberFormatter.basicDouble.string(from: value)
                ?? value.stringValue

        case let .signedDecimal(number):
            let value = NSDecimalNumber(decimal: number)

            return NumberFormatter.signedDouble.string(from: value)
                ?? value.stringValue

        case let .twoDigitsDecimal(number):
            let value = NSDecimalNumber(decimal: number)

            return NumberFormatter.twoDigitsDouble.string(from: value)
                ?? value.stringValue

        case let .string(text):
            return text

        case let .date(date):
            return "\(date)"
        }
    }

    public func formattedValue() -> String {
        switch self {
        case let .int(number):
            if number >= 1_000_000 {
                return Formatter.annotationValueInMillions.string(
                    from: NSNumber(value: number)
                ) ?? "\(number)"
            } else if number >= 1_000 {
                return Formatter.annotationValueInThousands.string(
                    from: NSNumber(value: number)
                ) ?? "\(number)"
            } else {
                return "\(number)"
            }

        case let .signedInt(number):
            let absoluteNumber = abs(number)
            let sign = number >= 0 ? "+" : "-"

            if absoluteNumber >= 1_000_000 {
                let formatted = Formatter.annotationValueInMillions.string(
                    from: NSNumber(value: absoluteNumber)
                ) ?? "\(absoluteNumber)"

                return "\(sign)\(formatted)"
            } else if absoluteNumber >= 1_000 {
                let formatted = Formatter.annotationValueInThousands.string(
                    from: NSNumber(value: absoluteNumber)
                ) ?? "\(absoluteNumber)"

                return "\(sign)\(formatted)"
            } else {
                return NumberFormatter.signedInt.string(
                    from: NSNumber(value: number)
                ) ?? "\(number)"
            }

        case let .double(number):
            if number >= 1_000_000 {
                return Formatter.annotationValueInMillions.string(
                    from: NSNumber(value: number)
                ) ?? "\(number)"
            } else if number >= 1_000 {
                return Formatter.annotationValueInThousands.string(
                    from: NSNumber(value: number)
                ) ?? "\(number)"
            } else {
                return NumberFormatter.basicDouble.string(
                    from: NSNumber(value: number)
                ) ?? "\(number)"
            }

        case let .signedDouble(number):
            let absoluteNumber = abs(number)
            let sign = number >= 0 ? "+" : "-"

            if absoluteNumber >= 1_000_000 {
                let formatted = Formatter.annotationValueInMillions.string(
                    from: NSNumber(value: absoluteNumber)
                ) ?? "\(absoluteNumber)"

                return "\(sign)\(formatted)"
            } else if absoluteNumber >= 1_000 {
                let formatted = Formatter.annotationValueInThousands.string(
                    from: NSNumber(value: absoluteNumber)
                ) ?? "\(absoluteNumber)"

                return "\(sign)\(formatted)"
            } else {
                return NumberFormatter.signedDouble.string(
                    from: NSNumber(value: number)
                ) ?? "\(number)"
            }

        case let .twoDigitsDouble(number):
            if number >= 1_000_000 {
                return Formatter.annotationValueInMillions.string(
                    from: NSNumber(value: number)
                ) ?? "\(number)"
            } else if number >= 1_000 {
                return Formatter.annotationValueInThousands.string(
                    from: NSNumber(value: number)
                ) ?? "\(number)"
            } else {
                return NumberFormatter.twoDigitsDouble.string(
                    from: NSNumber(value: number)
                ) ?? "\(number)"
            }

        case let .decimal(number):
            let value = NSDecimalNumber(decimal: number)

            if number >= 1_000_000 {
                return Formatter.annotationValueInMillions.string(from: value)
                    ?? value.stringValue
            } else if number >= 1_000 {
                return Formatter.annotationValueInThousands.string(from: value)
                    ?? value.stringValue
            } else {
                return NumberFormatter.basicDouble.string(from: value)
                    ?? value.stringValue
            }

        case let .signedDecimal(number):
            let absoluteNumber = abs(number)
            let absoluteValue = NSDecimalNumber(decimal: absoluteNumber)
            let value = NSDecimalNumber(decimal: number)
            let sign = number >= 0 ? "+" : "-"

            if absoluteNumber >= 1_000_000 {
                let formatted = Formatter.annotationValueInMillions.string(
                    from: absoluteValue
                ) ?? absoluteValue.stringValue

                return "\(sign)\(formatted)"
            } else if absoluteNumber >= 1_000 {
                let formatted = Formatter.annotationValueInThousands.string(
                    from: absoluteValue
                ) ?? absoluteValue.stringValue

                return "\(sign)\(formatted)"
            } else {
                return NumberFormatter.signedDouble.string(from: value)
                    ?? value.stringValue
            }

        case let .twoDigitsDecimal(number):
            let value = NSDecimalNumber(decimal: number)

            if number >= 1_000_000 {
                return Formatter.annotationValueInMillions.string(from: value)
                    ?? value.stringValue
            } else if number >= 1_000 {
                return Formatter.annotationValueInThousands.string(from: value)
                    ?? value.stringValue
            } else {
                return NumberFormatter.twoDigitsDouble.string(from: value)
                    ?? value.stringValue
            }

        case let .string(text):
            return text

        case let .date(date):
            return "\(date)"
        }
    }
}
