import Testing

@testable import DesignSystem

/// Names of the design system become names in Swift.
struct SwiftNameTests {
    /// Words and groups are joined in camel case.
    ///
    /// - Parameters:
    ///   - names: The names in the design system.
    ///   - expected: The name in Swift.
    @Test(arguments: [
        (["border", "control"], "borderControl"),
        (["layout", "gutter-narrow"], "layoutGutterNarrow"),
        (["text", "size-min", "h3"], "textSizeMinH3"),
        (["blue", "700"], "blue700"),
        (["link"], "link"),
    ])
    func joinsWords(names: [String], expected: String) {
        #expect("\(SwiftName(names))" == expected)
    }
}
