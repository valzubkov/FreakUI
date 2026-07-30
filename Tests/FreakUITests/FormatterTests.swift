import SwiftUI
import XCTest
@testable import FreakUI

@MainActor
final class FormatterTests: XCTestCase {
    func testNumberFormattingAndParsing() {
        let locale = Locale(identifier: "en_US_POSIX")
        let format = FNumberFormat(
            minimumFractionDigits: 1,
            maximumFractionDigits: 1,
            locale: locale
        )
        XCTAssertEqual(format.string(from: 1234.5), "1,234.5")
        XCTAssertEqual(format.double(from: "1,234.5"), 1234.5)
        XCTAssertEqual(FNumberFormat(style: .percentage, maximumFractionDigits: 0, locale: locale).string(from: 0.5), "50%")
    }

    func testNumericTextBindingUpdatesSourceValue() {
        var source = 12.5
        let sourceBinding = Binding(get: { source }, set: { source = $0 })
        let format = FNumberFormat(
            maximumFractionDigits: 1,
            locale: Locale(identifier: "en_US_POSIX")
        )
        let text = format.textBinding(for: sourceBinding)
        text.wrappedValue = "24.5"
        XCTAssertEqual(source, 24.5)
    }

    func testTemporalFormatsReturnStableContent() {
        let date = Date(timeIntervalSince1970: 1_704_153_600)
        let locale = Locale(identifier: "en_US_POSIX")
        let timeZone = TimeZone(secondsFromGMT: 0)!
        XCTAssertFalse(FDateFormat(.dayMonthYear, locale: locale, timeZone: timeZone).string(from: date).isEmpty)
        XCTAssertFalse(FTimeFormat(.hourMinute, locale: locale, timeZone: timeZone).string(from: date).isEmpty)
        let durationFormat = FDurationFormat(
            .hoursMinutesSeconds,
            locale: locale,
            timeZone: timeZone
        )
        XCTAssertEqual(durationFormat.string(from: 3661), "01:01:01")
    }

    func testValueTypeUsesExplicitFormatter() {
        let format = FNumberFormat(
            maximumFractionDigits: 2,
            notation: .compact,
            locale: Locale(identifier: "en_US_POSIX")
        )
        XCTAssertEqual(FValueType.double(1_250, format: format).formattedValue, "1.25 K")
    }
}
