/// What a design token stands for.
public enum TokenValue: Equatable, Sendable {
    /// A color by its red, green and blue in hexadecimal digits, such as `1d71b8`.
    case color(String)

    /// A plain number, such as the weight of a font.
    case number(Double)

    /// A length or a duration with its unit, such as 1.5 `rem`.
    case dimension(Double, unit: String)

    /// The four numbers of the curve that a motion follows.
    case curve([Double])

    /// Another token whose value this one takes, by its path.
    case reference([String])

    /// Words, such as the names of typefaces.
    case words

    /// Reads a value as it stands in the files of the design system.
    ///
    /// - Parameter json: The value of the key `$value`.
    init(json: Any) {
        switch json {
        case let text as String: self.init(text: text)
        case let measure as [String: Any]: self.init(measure: measure)
        case let numbers as [Double]: self = .curve(numbers)
        case let number as Double: self = .number(number)
        default: self = .words
        }
    }

    /// Reads a color, a reference to another token or words.
    ///
    /// - Parameter text: The value in quotation marks.
    private init(text: String) {
        if text.hasPrefix("#") {
            self = .color(String(text.dropFirst()))
        } else if text.hasPrefix("{") {
            self = .reference(text.dropFirst().dropLast().split(separator: ".").map(String.init))
        } else {
            self = .words
        }
    }

    /// Reads a number with its unit.
    ///
    /// - Parameter measure: The object with the keys `value` and `unit`.
    private init(measure: [String: Any]) {
        guard let value = measure["value"] as? Double, let unit = measure["unit"] as? String else {
            self = .words
            return
        }
        self = .dimension(value, unit: unit)
    }
}
