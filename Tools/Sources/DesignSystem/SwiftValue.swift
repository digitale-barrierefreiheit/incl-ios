/// The value of a token as an expression in Swift.
struct SwiftValue: CustomStringConvertible {
    /// How many points a unit of the design system is long: 1 rem is the size of text in a browser.
    private static let points = ["rem": 16.0, "px": 1.0, "pt": 1.0, "dp": 1.0]

    /// How many seconds a unit of time lasts.
    private static let seconds = ["ms": 0.001]

    /// The expression.
    let description: String

    /// Translates a value, unless Swift needs no such value, as for the names of typefaces.
    ///
    /// - Parameter value: The value of a token.
    init?(_ value: TokenValue) {
        switch value {
        case .color(let digits): description = "Color(hex: 0x\(digits.uppercased()))"
        case .number(let number): description = Self.source(of: number)
        case .dimension(let number, let unit): description = Self.source(of: number * Self.factor(of: unit))
        case .curve(let numbers): description = Self.source(ofCurve: numbers)
        case .reference(let path): description = "Colors.\(SwiftName(Array(path.dropFirst())))"
        case .words: return nil
        }
    }

    /// How much of a point or a second a unit is.
    ///
    /// Shares of the font size stay as they are.
    ///
    /// - Parameter unit: The unit, such as `rem`.
    /// - Returns: The number by which a value with this unit is multiplied.
    private static func factor(of unit: String) -> Double {
        points[unit] ?? seconds[unit] ?? 1
    }

    /// Writes a number without needless digits.
    ///
    /// - Parameter number: The number.
    /// - Returns: The number in Swift, such as `24` or `1.55`.
    private static func source(of number: Double) -> String {
        let rounded = (number * 10_000).rounded() / 10_000
        return rounded == rounded.rounded() ? String(Int(rounded)) : String(rounded)
    }

    /// Writes the curve of a motion.
    ///
    /// - Parameter numbers: The coordinates of its two control points.
    /// - Returns: The curve in Swift.
    private static func source(ofCurve numbers: [Double]) -> String {
        let controls = stride(from: 0, to: numbers.count, by: 2).map { index in
            "UnitPoint(x: \(source(of: numbers[index])), y: \(source(of: numbers[index + 1])))"
        }
        return """
            UnitCurve.bezier(
                        startControlPoint: \(controls[0]),
                        endControlPoint: \(controls[1])
                    )
            """
    }
}
