import XCTest

/// The showcase as tests need it.
extension XCUIApplication {
    /// What the names of all examples begin with.
    static let examplePrefix = "example-"

    /// Starts the showcase, which speaks German.
    ///
    /// - Parameters:
    ///   - start: What the showcase shows first.
    ///   - settings: What is different from an ordinary device, such as the text size.
    /// - Returns: The running showcase.
    static func launched(at start: Start, with settings: [String] = []) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(de)", "-AppleLocale", "de_DE"] + settings
        app.launchEnvironment = start.environment
        app.launch()
        return app
    }

    /// Finds an example.
    ///
    /// - Parameter name: The name of the example.
    /// - Returns: The part of the screen that shows it.
    func example(_ name: String) -> XCUIElement {
        descendants(matching: .any)[Self.examplePrefix + name].firstMatch
    }
}
