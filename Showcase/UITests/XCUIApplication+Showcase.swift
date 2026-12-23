import XCTest

/// The showcase as tests need it.
extension XCUIApplication {
    /// What the names of all examples begin with.
    static let examplePrefix = "example-"

    /// The settings of a device on which people have chosen the largest text.
    static let largestText = [textSizeKey, "UICTContentSizeCategoryAccessibilityXXXL"]

    /// The settings of a device on which people have chosen the largest of the usual text sizes.
    static let largeText = [textSizeKey, "UICTContentSizeCategoryXXXL"]

    /// The setting of the device that holds the text size.
    private static let textSizeKey = "-UIPreferredContentSizeCategoryName"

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

    /// Writes into the field that has the focus.
    ///
    /// - Parameter words: What somebody writes.
    func write(_ words: String) {
        closeIntroductionOfKeyboard()
        typeText(words)
    }

    /// Closes the introduction with which the system covers its keyboard when somebody writes for the first
    /// time on a device.
    func closeIntroductionOfKeyboard() {
        let introduction = descendants(matching: .any)["UIContinuousPathIntroductionView"].firstMatch
        if introduction.waitForExistence(timeout: 2) { introduction.buttons.firstMatch.tap() }
    }

    /// The button that closes the keyboard of a text area.
    var keyboardCloser: XCUIElement { buttons["Tastatur schließen"].firstMatch }

    /// Finds an example.
    ///
    /// - Parameter name: The name of the example.
    /// - Returns: The part of the screen that shows it.
    func example(_ name: String) -> XCUIElement {
        descendants(matching: .any)[Self.examplePrefix + name].firstMatch
    }
}
