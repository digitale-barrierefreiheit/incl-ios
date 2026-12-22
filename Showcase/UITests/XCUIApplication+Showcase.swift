import XCTest

/// The showcase as tests need it.
extension XCUIApplication {
    /// What the names of all examples begin with.
    private static let examplePrefix = "example-"

    /// The names of all examples on the page that is open, of which every page has one at least.
    var exampleNames: [String] {
        let examples = descendants(matching: .any)
            .matching(NSPredicate(format: "identifier BEGINSWITH %@", Self.examplePrefix))
        XCTAssert(examples.firstMatch.waitForExistence(timeout: 10), "This page has no examples.")
        return examples.allElementsBoundByIndex.map {
            String($0.identifier.dropFirst(Self.examplePrefix.count))
        }
    }

    /// Prepares the showcase, which speaks German.
    ///
    /// - Parameters:
    ///   - page: The page that opens at once.
    ///   - example: The only example that the test wants to see, if any.
    convenience init(page: Page, example: String? = nil) {
        self.init()
        launchArguments = ["-AppleLanguages", "(de)", "-AppleLocale", "de_DE"]
        launchEnvironment = ["SHOWCASE_PAGE": page.rawValue]
        launchEnvironment["SHOWCASE_EXAMPLE"] = example
    }

    /// Starts the showcase.
    ///
    /// - Parameters:
    ///   - page: The page that opens at once.
    ///   - example: The only example that the test wants to see, if any.
    /// - Returns: The running showcase.
    static func launched(page: Page, example: String? = nil) -> XCUIApplication {
        let app = XCUIApplication(page: page, example: example)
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

    /// Finds whatever VoiceOver calls by a name.
    ///
    /// - Parameters:
    ///   - type: The type of the element.
    ///   - name: What the name begins with.
    /// - Returns: The first element of this type with this name.
    func element(_ type: XCUIElement.ElementType = .any, named name: String) -> XCUIElement {
        descendants(matching: type).matching(NSPredicate(format: "label BEGINSWITH %@", name)).firstMatch
    }
}
