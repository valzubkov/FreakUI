import SwiftUI
import XCTest
@testable import FreakUI

private struct LargeTokenTheme: FTheme {
    let spacingScale: FSpacingScale = .medium
    let radiusScale: FRadiusScale = .medium
    let lightPrimaryAccent = "#123456"
    let darkPrimaryAccent = "#ABCDEF"
}

@MainActor
final class ColorAndSizingTests: XCTestCase {
    func testHexConversion() {
        XCTAssertEqual(Color(hex: "#ABC").toHex(), "#AABBCC")
        XCTAssertEqual(Color(hex: "not-a-color").toHex(), "#000000")
        XCTAssertEqual(Color(hex: "#12ZZZZ").toHex(), "#000000")
    }

    func testContrastMath() {
        XCTAssertEqual(FColorContrast.ratio(foreground: "#000000", background: "#FFFFFF"), 21, accuracy: 0.01)
        XCTAssertEqual(FColorContrast.ratio(foreground: "#FFFFFF", background: "#FFFFFF"), 1, accuracy: 0.01)
    }

    func testReadableForegroundChoosesBlackOrWhiteAcrossRepresentativeColors() {
        XCTAssertEqual(Color(hex: "#FFFFFF").fReadableForeground(in: .light).toHex(), "#000000")
        XCTAssertEqual(Color(hex: "#000000").fReadableForeground(in: .light).toHex(), "#FFFFFF")
        XCTAssertEqual(Color(hex: "#FF0000").fReadableForeground(in: .light).toHex(), "#000000")
        XCTAssertEqual(Color(hex: "#1E506C").fReadableForeground(in: .light).toHex(), "#FFFFFF")
        XCTAssertEqual(Color(hex: "#808080").fReadableForeground(in: .light).toHex(), "#000000")
    }

    func testExtendedTokenLadders() {
        FThemeManager.shared.configure(with: LargeTokenTheme())
        XCTAssertEqual(CGFloat.radius2XL, 20)
        XCTAssertEqual(CGFloat.radius3XL, 22)
        XCTAssertEqual(CGFloat.radius4XL, 24)
        XCTAssertEqual(CGFloat.radius5XL, 26)
        XCTAssertEqual(CGFloat.height4XL, 62)
        XCTAssertEqual(CGFloat.height5XL, 66)
    }

    func testComponentSizesIncreaseControlHeight() {
        let heights = FComponentSize.allCases.map(\.controlHeight)
        XCTAssertEqual(heights, heights.sorted())
        XCTAssertEqual(Set(heights).count, FComponentSize.allCases.count)
    }
}
