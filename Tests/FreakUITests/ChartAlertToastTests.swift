import XCTest
@testable import FreakUI

@MainActor
final class ChartAlertToastTests: XCTestCase {
    func testProgressClampsToUnitInterval() {
        XCTAssertEqual(FChartMath.normalizedProgress(value: -1, total: 10), 0)
        XCTAssertEqual(FChartMath.normalizedProgress(value: 5, total: 10), 0.5)
        XCTAssertEqual(FChartMath.normalizedProgress(value: 20, total: 10), 1)
        XCTAssertEqual(FChartMath.normalizedProgress(value: 5, total: 0), 0)
    }

    func testProportionWidthsIgnoreNegativesAndReserveGaps() {
        let widths = FChartMath.proportionWidths(
            values: [2, -1, 3],
            total: 10,
            availableWidth: 100,
            gap: 4
        )
        XCTAssertEqual(widths.count, 2)
        XCTAssertEqual(widths[0], 19.2, accuracy: 0.0001)
        XCTAssertEqual(widths[1], 28.8, accuracy: 0.0001)
        XCTAssertEqual(widths.reduce(0, +), 48, accuracy: 0.0001)
    }

    func testAlertSuppliesDefaultOKAction() {
        let alert = FAlert(title: "Notice")
        XCTAssertEqual(alert.actions.count, 1)
        XCTAssertTrue(alert.actions[0].isEnabled)
    }

    func testToastRequestsQueueAndAdvanceInOrder() {
        let manager = FToastManager.shared
        manager.dismissAll()
        manager.show("First", duration: .long)
        manager.show("Second", duration: .long)
        XCTAssertEqual(manager.currentMessage, "First")
        XCTAssertEqual(manager.queuedCount, 1)
        manager.dismiss()
        XCTAssertEqual(manager.currentMessage, "Second")
        XCTAssertEqual(manager.queuedCount, 0)
        manager.dismissAll()
    }
}
