import XCTest

/// The way through the exhibition, where every example has the screen for itself.
extension XCUIApplication {
    /// How much a sheet or a popover shows above its bar.
    private static let roomAboveBar: CGFloat = 16

    /// The button that leads to the next example.
    private var nextButton: XCUIElement {
        buttons["Nächstes Beispiel"]
    }

    /// The name of the example that is on the screen.
    private var exampleName: String {
        let example = descendants(matching: .any)
            .matching(NSPredicate(format: "identifier BEGINSWITH %@", Self.examplePrefix))
            .firstMatch
        XCTAssert(example.waitForExistence(timeout: .patience), "There is no example on the screen.")
        return String(example.identifier.dropFirst(Self.examplePrefix.count))
    }

    /// Goes through the exhibition from the first example to the last one, and opens whatever has a picture
    /// of its own.
    ///
    /// - Parameter visit: What happens with each example, and with what opens from it.
    /// - Throws: Whatever a visit throws.
    func visitExamples(_ visit: (Exhibit) throws -> Void) rethrows {
        var isAtEnd = false
        while !isAtEnd {
            let example = Exhibit(name: exampleName, app: self, start: nextButton.frame.maxY)
            try visit(example)
            if let opening = Opening.all[example.name] { try open(opening, above: example, for: visit) }
            isAtEnd = !nextButton.isEnabled
            if !isAtEnd { nextButton.tap() }
        }
    }

    /// Opens something from an example, and closes it after a visit.
    ///
    /// A sheet may begin above the example, and its upper edge above its bar.
    ///
    /// - Parameters:
    ///   - opening: What opens.
    ///   - example: The example.
    ///   - visit: What happens while it is open.
    /// - Throws: Whatever the visit throws.
    private func open(
        _ opening: Opening,
        above example: Exhibit,
        for visit: (Exhibit) throws -> Void
    ) rethrows {
        let top = nextButton.frame.minY
        element(.button, named: opening.opener).tap()
        let closer = element(named: opening.closer)
        XCTAssert(closer.waitForExistence(timeout: .patience), "\(opening.name) does not open.")
        let bar = navigationBars.firstMatch
        let edge = bar.exists ? max(top, bar.frame.minY - Self.roomAboveBar) : example.start
        try visit(Exhibit(name: opening.name, app: self, start: min(edge, example.start), isOpened: true))
        closer.tap()
        XCTAssert(closer.waitForNonExistence(timeout: .patience), "\(opening.name) does not close.")
    }

    /// Goes on to an example that stands behind the one on the screen.
    ///
    /// - Parameter name: The name of the example.
    func goOn(to name: String) {
        while exampleName != name, nextButton.isEnabled { nextButton.tap() }
    }
}
