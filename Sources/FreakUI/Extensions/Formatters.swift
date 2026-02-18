//
//  Formatters.swift
//  FreakUI
//
//  Created by Valentine Zubkov on 13.07.2024.
//

import SwiftUI

extension DateFormatter {
    /// –> "12 Mart, 2024 at 4:56 PM"
    public static let timeStampInLocalTimezone: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM, yyyy 'at' h:mm a"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone.current
        return formatter
    }()
    
    /// –> "2 Oct, 2024"
    public static let dateMonthYear: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM, yyyy"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter
    }()
    
    /// –> "2 Oct"
    public static let dateMonth: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM"
        return formatter
    }()
    
    /// -> "Friday, 26 Oct"
    public static let weekdayDateMonth: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, d MMM"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter
    }()
    
    /// –> "15.06"
    public static let dayDate: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM"
        return formatter
    }()
    
    /// –> "October 2024"
    public static let monthYear: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter
    }()

    /// –> "Monday"
    public static let weekdayOnly: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE"
        return formatter
    }()
    
    /// –> "14:50"
    public static let hoursAndMinuted: DateFormatter = {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter
    }()
    
    /// –> "Jun"
    public static let monthShort: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter
    }()
    
    /// –> "June"
    public static let monthFull: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter
    }()
}

extension NumberFormatter {
    /// –> "12.5"
    public static let basicDouble: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 1
        return formatter
    }()
    
    /// –> "+12.5" or "-12.5"
    public static let signedDouble: NumberFormatter = {
       let formatter = NumberFormatter()
       formatter.numberStyle = .decimal
       formatter.maximumFractionDigits = 1
       formatter.positivePrefix = "+"
       return formatter
    }()
    
    /// –> "12.45"
    public static let twoDigitsDouble: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 2
        return formatter
    }()

    /// –> "+12" or "-12"
    public static let signedInt: NumberFormatter = {
       let formatter = NumberFormatter()
       formatter.numberStyle = .decimal
       formatter.maximumFractionDigits = 1
       formatter.positivePrefix = "+"
       return formatter
    }()
    
    /// –> Decimal to String
    public static let decimalToString: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.locale = Locale.current
        return formatter
    }()
    
    /// –> Without spacings
    public static let noGroupingDecimal: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = "" // Remove any grouping separators
        formatter.maximumFractionDigits = 2 // Adjust based on your needs
        return formatter
    }()
}

extension Date {
    /// –> "Apr 24"
    public func monthYearShort() -> String {
        let monthFormatter = DateFormatter()
        monthFormatter.dateFormat = "MMM"
        let yearFormatter = DateFormatter()
        yearFormatter.dateFormat = "yy"
        
        let monthString = monthFormatter.string(from: self)
        let yearString = yearFormatter.string(from: self)
        
        return "\(monthString) \(yearString)"
    }
    
    /// –> "2 Apr"
    public func formattedWeekStart() -> String {
        let calendar = Calendar.current
        let firstDay = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: self))!
        return DateFormatter.dateMonth.string(from: firstDay)
    }
    
    /// –> "2 Apr"
    public func formattedMonthStart() -> String {
        let calendar = Calendar.current
        let firstDay = calendar.date(from: calendar.dateComponents([.year, .month], from: self))!
        return DateFormatter.monthShort.string(from: firstDay)
    }
    
    /// –> "8 Apr"
    public func formattedWeekEnd() -> String {
        let calendar = Calendar.current
        let firstDay = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: self))!
        let lastDay = calendar.date(byAdding: .day, value: 6, to: firstDay)!
        return DateFormatter.dateMonth.string(from: lastDay)
    }
    
    /// –> "2 Apr – 8 Apr"
    public func weekDateRange() -> String {
        "\(formattedWeekStart()) – \(formattedWeekEnd())"
    }
}

extension DateComponents {
    public var yearFormat: String {
        guard let date = Calendar.current.date(from: self) else {
            return "\(year ?? 2000)"
        }
        let dateFormatter = DateFormatter()
        dateFormatter.setLocalizedDateFormatFromTemplate("y")
        return dateFormatter.string(from: date)
    }

    public var monthYearFormat: String {
        guard let date = Calendar.current.date(from: self) else {
            return "\(month ?? 1)/\(year ?? 2000)"
        }
        let dateFormatter = DateFormatter()
        dateFormatter.setLocalizedDateFormatFromTemplate("MMMM y")
        return dateFormatter.string(from: date)
    }

    public var monthFormat: String {
        guard let date = Calendar.current.date(from: self) else {
            return "\(month ?? 1)"
        }
        let dateFormatter = DateFormatter()
        dateFormatter.setLocalizedDateFormatFromTemplate("MMMM")
        return dateFormatter.string(from: date)
    }

    public var shortMonthYearFormat: String {
        guard let date = Calendar.current.date(from: self) else {
            return "\(month ?? 1)/\(year ?? 2000)"
        }
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MMM yy"
        return dateFormatter.string(from: date)
    }
}

public struct Formatter {
    private init() {}
    
    public static let date: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM"
        return formatter
    }()

    public static let time: DateFormatter = {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter
    }()
    
    public static let number: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 2
        return formatter
    }()
    
    public static let annotationValue: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 1
        return formatter
    }()
    
    public static let annotationValueInThousands: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.allowsFloats = true
        formatter.positiveSuffix = " K"
        formatter.multiplier = 0.001
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 2
        return formatter
    }()
    
    public static let annotationValueInThousandsSimple: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.allowsFloats = true
        formatter.multiplier = 0.001
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 2
        return formatter
    }()

    public static let annotationValueInMillions: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.allowsFloats = true
        formatter.positiveSuffix = " M"
        formatter.multiplier = 0.000001
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 2
        return formatter
    }()
}

extension Decimal {
    public var doubleValue:Double {
        NSDecimalNumber(decimal:self).doubleValue
    }
}

extension Binding where Value == String {
    public static func doubleToStringForUserInput(_ double: Binding<Double>) -> Binding<String> {
        Binding<String>(
            get: {
                let formatter = NumberFormatter()
                formatter.numberStyle = .decimal
                formatter.locale = Locale.current
                return formatter.string(from: NSNumber(value: double.wrappedValue)) ?? ""
            },
            set: { newValue in
                let filtered = newValue.filter { "0123456789.,".contains($0) }
                let components = filtered.components(separatedBy: CharacterSet(charactersIn: ".,"))
                
                let integerPart = components[0]
                let decimalPart = components.count > 1 ? components[1] : ""
                
                let normalized = integerPart + (decimalPart.isEmpty ? "" : "." + decimalPart)
                
                if let number = Double(normalized) {
                    double.wrappedValue = number
                }
            }
        )
    }
    
    public static func intToStringForUserInput(_ int: Binding<Int>) -> Binding<String> {
        Binding<String>(
            get: {
                let formatter = NumberFormatter()
                formatter.numberStyle = .decimal
                formatter.locale = Locale.current
                return formatter.string(from: NSNumber(value: int.wrappedValue)) ?? ""
            },
            set: { newValue in
                let filtered = newValue.filter { "0123456789.,".contains($0) }
                let components = filtered.components(separatedBy: CharacterSet(charactersIn: ".,"))
                
                let integerPart = components[0]
                let decimalPart = components.count > 1 ? components[1] : ""
                
                let normalized = integerPart + (decimalPart.isEmpty ? "" : "." + decimalPart)
                
                if let number = Int(normalized) {
                    int.wrappedValue = number
                }
            }
        )
    }
}
