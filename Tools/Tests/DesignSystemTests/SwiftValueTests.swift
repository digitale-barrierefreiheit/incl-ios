import Testing

@testable import DesignSystem

/// Values of the design system become expressions in Swift.
struct SwiftValueTests {
    /// Lengths become points, times seconds, and references names of colors.
    ///
    /// - Parameters:
    ///   - value: The value of a token.
    ///   - expected: The expression.
    @Test(arguments: [
        (TokenValue.color("11558e"), "Color(hex: 0x11558E)"),
        (.reference(["color", "blue-muted", "300"]), "Colors.blueMuted300"),
        (.dimension(1.375, unit: "rem"), "22"),
        (.dimension(0.0625, unit: "rem"), "1"),
        (.dimension(44, unit: "pt"), "44"),
        (.dimension(-0.01, unit: "em"), "-0.01"),
        (.dimension(120, unit: "ms"), "0.12"),
        (.number(1.55), "1.55"),
    ])
    func translates(value: TokenValue, expected: String) {
        #expect(SwiftValue(value)?.description == expected)
    }

    /// The curve of a motion names its two control points.
    @Test func translatesCurves() {
        let curve = SwiftValue(.curve([0.2, 0, 0, 1]))?.description
        #expect(curve?.contains("startControlPoint: UnitPoint(x: 0.2, y: 0)") == true)
        #expect(curve?.contains("endControlPoint: UnitPoint(x: 0, y: 1)") == true)
    }

    /// The names of typefaces have no counterpart.
    @Test func leavesOutWords() {
        #expect(SwiftValue(.words)?.description == nil)
    }
}
