import XCTest

/// The showcase as tests need it.
extension XCUIApplication {
    /// What the names of all examples begin with.
    private static let examplePrefix = "example-"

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

    /// Goes through the exhibition from the first example to the last one.
    ///
    /// - Parameter visit: What happens with each example, which it gets by its name.
    /// - Throws: Whatever a visit throws.
    func visitExamples(_ visit: (String) throws -> Void) rethrows {
        let next = buttons["Nächstes Beispiel"]
        try visit(exampleName)
        while next.isEnabled {
            next.tap()
            try visit(exampleName)
        }
    }

    /// The name of the example that is on the screen.
    private var exampleName: String {
        let example = descendants(matching: .any)
            .matching(NSPredicate(format: "identifier BEGINSWITH %@", Self.examplePrefix))
            .firstMatch
        XCTAssert(example.waitForExistence(timeout: 10), "There is no example on the screen.")
        return String(example.identifier.dropFirst(Self.examplePrefix.count))
    }

    /// Shows an example part by part, if it is higher than the screen.
    ///
    /// - Parameters:
    ///   - name: The name of the example.
    ///   - visit: What happens with each part while it is on the screen.
    /// - Throws: Whatever a visit throws.
    func visitParts(ofExample name: String, _ visit: () throws -> Void) rethrows {
        let example = example(name)
        var start = CGFloat.infinity
        while example.frame.minY < start {
            try visit()
            start = example.frame.minY
            if example.frame.maxY > frame.maxY { scrollOn() }
        }
    }

    /// Moves the page up by two thirds of the screen, and stops there.
    private func scrollOn() {
        let lowerPoint = coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.85))
        let upperPoint = coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.18))
        lowerPoint.press(
            forDuration: 0.1,
            thenDragTo: upperPoint,
            withVelocity: .slow,
            thenHoldForDuration: 0.2
        )
    }
}
