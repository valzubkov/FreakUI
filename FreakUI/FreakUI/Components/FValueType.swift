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
    case string(String)
    case date(Date)
    
    /// Function that returns plain value without any numeric formatting
    /// - Returns: ``String``
    public func plainValue() -> String {
        switch self {
        case let .int(number):
            return "\(number)"
        case let .signedInt(number):
            return NumberFormatter.signedInt.string(from: NSNumber(value: number)) ?? "\(number)"
        case let .double(number):
            return NumberFormatter.basicDouble.string(from: NSNumber(value: number)) ?? "\(number)"
        case let .signedDouble(number):
            return NumberFormatter.signedDouble.string(from: NSNumber(value: number)) ?? "\(number)"
        case let .twoDigitsDouble(number):
                return NumberFormatter.twoDigitsDouble.string(from: NSNumber(value: number)) ?? "\(number)"
        case let .string(text):
            return text
        case let .date(date):
            return "\(date)"
        }
    }
    
    /// Function that returns formatted numeric value
    /// - Returns: ``String``
    public func formattedValue() -> String {
        switch self {
        case .int(let number):
            if number >= 1_000_000 {
                return Formatter.annotationValueInMillions.string(from: NSNumber(value: number)) ?? "\(number)"
            } else if number >= 1_000 {
                return Formatter.annotationValueInThousands.string(from: NSNumber(value: number)) ?? "\(number)"
            } else {
                return "\(number)"
            }
            
        case .signedInt(let number):
            let absNumber = abs(number)
            let sign = number >= 0 ? "+" : "-"
            
            if absNumber >= 1_000_000 {
                let formatted = Formatter.annotationValueInMillions.string(from: NSNumber(value: absNumber)) ?? "\(absNumber)"
                return "\(sign)\(formatted)"
            } else if absNumber >= 1_000 {
                let formatted = Formatter.annotationValueInThousands.string(from: NSNumber(value: absNumber)) ?? "\(absNumber)"
                return "\(sign)\(formatted)"
            } else {
                return NumberFormatter.signedInt.string(from: NSNumber(value: number)) ?? "\(number)"
            }
            
        case .double(let number):
            if number >= 1_000_000 {
                return Formatter.annotationValueInMillions.string(from: NSNumber(value: number)) ?? "\(number)"
            } else if number >= 1_000 {
                return Formatter.annotationValueInThousands.string(from: NSNumber(value: number)) ?? "\(number)"
            } else {
                return NumberFormatter.basicDouble.string(from: NSNumber(value: number)) ?? "\(number)"
            }
            
        case .signedDouble(let number):
            let absNumber = abs(number)
            let sign = number >= 0 ? "+" : "-"
            
            if absNumber >= 1_000_000 {
                let formatted = Formatter.annotationValueInMillions.string(from: NSNumber(value: absNumber)) ?? "\(absNumber)"
                return "\(sign)\(formatted)"
            } else if absNumber >= 1_000 {
                let formatted = Formatter.annotationValueInThousands.string(from: NSNumber(value: absNumber)) ?? "\(absNumber)"
                return "\(sign)\(formatted)"
            } else {
                return NumberFormatter.signedDouble.string(from: NSNumber(value: number)) ?? "\(number)"
            }
            
        case .twoDigitsDouble(let number):
            if number >= 1_000_000 {
                return Formatter.annotationValueInMillions.string(from: NSNumber(value: number)) ?? "\(number)"
            } else if number >= 1_000 {
                return Formatter.annotationValueInThousands.string(from: NSNumber(value: number)) ?? "\(number)"
            } else {
                return NumberFormatter.twoDigitsDouble.string(from: NSNumber(value: number)) ?? "\(number)"
            }
            
        case .string(let text):
            return text
            
        case .date(let date):
            return "\(date)"
        }
    }
}
