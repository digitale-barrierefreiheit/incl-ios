/// A drawing of the design system that stands beside words or for them.
struct Symbol: Decodable {
    /// What the file of the design system calls the parts of a symbol.
    private enum CodingKeys: String, CodingKey {
        /// The name after what the symbol means.
        case name

        /// The German name.
        case germanName = "de"

        /// The drawing.
        case svg

        /// Whether the drawing follows the reading direction.
        case isMirrored = "mirror"
    }

    /// The name after what it means, such as `audio-description`.
    let name: String

    /// The German name, which people hear where no word stands beside the symbol.
    let germanName: String

    /// The drawing as an SVG.
    let svg: String

    /// Whether the drawing follows the reading direction, such as an arrow that points back.
    ///
    /// The file says so only for those that do.
    var isMirrored: Bool?

    /// The case of the symbol in the enumeration of all symbols.
    var declaration: String {
        let caseName = SwiftName([name])
        let rawValue = "\(caseName)" == name ? "" : " = \"\(name)\""
        return "    /// „\(germanName)“\n    case \(caseName)\(rawValue)\n"
    }
}
