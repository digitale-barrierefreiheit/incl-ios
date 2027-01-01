import XCTest

/// The way through a page that is higher than the screen.
extension XCUIApplication {
    /// The longest way that a finger moves the page at once, as a share of the height of the screen.
    private static let longestWay: CGFloat = 2 / 3

    /// How often a finger moves the page before a test gives up.
    private static let mostTurns = 20

    /// Moves the page up, and stops there.
    ///
    /// The finger moves at once. If it rested on a text field first, the system would not move the page.
    ///
    /// - Parameter way: How far the page moves, as a share of the height of the screen.
    func scrollOn(by way: CGFloat = longestWay) {
        let lowerEnd: CGFloat = 0.85
        let lowerPoint = coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: lowerEnd))
        let upperPoint = coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: lowerEnd - way))
        lowerPoint.press(
            forDuration: 0,
            thenDragTo: upperPoint,
            withVelocity: .slow,
            thenHoldForDuration: 0.2
        )
    }

    /// Brings people back to the beginning of the page with a tap on the status bar.
    ///
    /// On an iPad, the page stands below the right part of the bar, beside the catalog. A busy machine may
    /// lose a tap, so another one follows if the page has not moved.
    ///
    /// - Parameter element: A part of the page that nobody sees from its beginning.
    func returnToBeginning(awayFrom element: XCUIElement) {
        for _ in 1...3 where element.isPartlyInView {
            coordinate(withNormalizedOffset: CGVector(dx: 0.8, dy: 0))
                .withOffset(CGVector(dx: 0, dy: 12))
                .tap()
            _ = element.wait(for: \.isPartlyInView, toEqual: false, timeout: 3)
        }
    }

    /// Moves the page up until people see the whole of an element.
    ///
    /// - Parameter element: The part of the page, which a list may create only then.
    func scrollOn(until element: XCUIElement) {
        var turns = 0
        while !element.isInView, turns < Self.mostTurns {
            scrollOn()
            turns += 1
        }
    }

    /// Moves the page up until a part of it stands in the upper half of the screen.
    ///
    /// - Parameter element: The part of the page.
    func scroll(to element: XCUIElement) {
        for _ in 0..<10 where element.frame.minY > frame.midY {
            let way = element.frame.minY / frame.height - 0.25
            scrollOn(by: min(way, Self.longestWay))
        }
    }
}
