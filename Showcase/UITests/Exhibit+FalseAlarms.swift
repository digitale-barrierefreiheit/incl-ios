import XCTest

/// Where the system finds a barrier although there is none.
extension Exhibit {
    /// The least contrast of words that WCAG 2.2 demands at level AA.
    private static let leastContrast: Float = 4.5

    /// Tells whether the system is mistaken.
    ///
    /// Behind what people have opened, it finds words that VoiceOver does not know. VoiceOver leaves out the
    /// page there on purpose. It also misses the contrast of the line below the example, which only the
    /// tests know.
    ///
    /// - Parameter issue: What the system has found.
    /// - Returns: Whether it is no barrier.
    /// - Throws: An error if there is no picture of the element.
    func isFalseAlarm(_ issue: XCUIAccessibilityAuditIssue) throws -> Bool {
        guard let element = issue.element else { return isOpened }
        if belongsToKeyboard(element) { return true }
        guard issue.auditType == .contrast else { return false }
        return try isCut(element) || element.label == Self.lastWords || isReadableInBar(element)
    }

    /// Tells whether an element is a part of the keyboard.
    ///
    /// The system also checks the words that it proposes itself, which have no name as long as nobody writes.
    ///
    /// - Parameter element: The element.
    /// - Returns: Whether it stands below the room for the app.
    private func belongsToKeyboard(_ element: XCUIElement) -> Bool {
        element.frame.minY >= app.room.maxY
    }

    /// Tells whether people see only a piece of an element.
    ///
    /// The system then takes the wrong colors. The element is complete in the part before or behind this one,
    /// and counts there.
    ///
    /// - Parameter element: The element.
    /// - Returns: Whether the rest of it is out of view.
    private func isCut(_ element: XCUIElement) -> Bool {
        !area.contains(element.frame)
    }

    /// Tells whether people can read the words of a button in a bar.
    ///
    /// On iOS 27, the system takes wrong colors for such a button on Liquid Glass. A picture decides.
    ///
    /// - Parameter element: The button, or an element elsewhere.
    /// - Returns: Whether its words stand out enough. It is `false` for everything outside of a bar.
    /// - Throws: An error if there is no picture of the button.
    private func isReadableInBar(_ element: XCUIElement) throws -> Bool {
        let bar = app.navigationBars.firstMatch
        guard bar.exists, bar.frame.contains(element.frame) else { return false }
        return try element.contrast() >= Self.leastContrast
    }
}
