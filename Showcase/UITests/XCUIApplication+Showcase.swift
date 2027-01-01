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

    /// The settings of a German device on which people have written before.
    ///
    /// On a new one, the system covers its first keyboard with an introduction, and what a test types gets
    /// lost.
    private static let usualSettings = [
        "-AppleLanguages", "(de)", "-AppleLocale", "de_DE", "-DidShowContinuousPathIntroduction", "YES",
    ]

    /// Starts the showcase, which speaks German.
    ///
    /// - Parameters:
    ///   - start: What the showcase shows first.
    ///   - settings: What is different from an ordinary device, such as the text size.
    /// - Returns: The running showcase.
    static func launched(at start: Start, with settings: [String] = []) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = usualSettings + settings
        app.launchEnvironment = start.environment
        app.launch()
        return app
    }

    /// Writes into the field that has the focus, as soon as the keyboard is open.
    ///
    /// - Parameter words: What somebody writes.
    func write(_ words: String) {
        _ = keyboards.firstMatch.waitForExistence(timeout: .patience)
        typeText(words)
    }

    /// Turns the device, and waits until the app has followed.
    ///
    /// - Parameter orientation: How somebody holds the device.
    func turn(to orientation: UIDeviceOrientation) {
        XCUIDevice.shared.orientation = orientation
        XCTAssert(wait(for: \.isOnItsSide, toEqual: orientation.isLandscape, timeout: .patience))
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
