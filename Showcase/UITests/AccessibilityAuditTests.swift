import XCTest

/// Every example passes the checks with which the system finds barriers.
@MainActor
final class AccessibilityAuditTests: XCTestCase {
    /// What the system checks reliably, such as names, contrasts and targets.
    ///
    /// It would also check whether letters grow and whether texts are cut off. But it looks only a tenth of a
    /// second after it has changed the text size, and reports words that are just moving to the next line.
    /// `ControlSizeTests` measures this instead, and `ScreenshotTests` shows it.
    private static let checks = XCUIAccessibilityAuditType.all.subtracting([.dynamicType, .textClipped])

    /// How far the page moves before the system tries again, as a share of the height of the screen.
    private static let shortWay: CGFloat = 0.05

    /// Light mode has no barriers.
    ///
    /// - Throws: An error if the system cannot check the app.
    func testFindsNoBarriersInLightMode() throws {
        try checkExamples(in: .light)
    }

    /// Dark mode has no barriers.
    ///
    /// - Throws: An error if the system cannot check the app.
    func testFindsNoBarriersInDarkMode() throws {
        try checkExamples(in: .dark)
    }

    /// Lets the system check every part of every example and of what opens from it, because it only looks at
    /// what is on the screen.
    ///
    /// - Parameter mode: Whether the examples are light or dark.
    /// - Throws: An error if the system cannot check the app.
    private func checkExamples(in mode: Start.Mode) throws {
        continueAfterFailure = true
        let app = XCUIApplication.launched(at: .exhibition(mode: mode))
        try app.visitExamples { exhibit in
            try XCTContext.runActivity(named: exhibit.name) { _ in
                try exhibit.visitParts { try check(exhibit) }
            }
        }
    }

    /// Lets the system check what is on the screen, if need be a little further down.
    ///
    /// On iOS 27, the system never comes to an end with some pictures, and gives up after 15 seconds. It
    /// would do so again as long as the page stands at the same place. What people have opened closes as soon
    /// as the page moves, so there is no second try for it.
    ///
    /// - Parameter exhibit: What the exhibition shows.
    /// - Throws: An error if the system cannot check the app.
    private func check(_ exhibit: Exhibit) throws {
        do {
            try findBarriers(in: exhibit)
        } catch {
            guard !exhibit.isOpened else { throw error }
            exhibit.app.scrollOn(by: Self.shortWay)
            try findBarriers(in: exhibit)
        }
    }

    /// Lets the system report every barrier that it finds on the screen, except for false alarms.
    ///
    /// - Parameter exhibit: What the exhibition shows.
    /// - Throws: An error if the system cannot check the app.
    private func findBarriers(in exhibit: Exhibit) throws {
        try exhibit.app.performAccessibilityAudit(for: Self.checks) { try exhibit.isFalseAlarm($0) }
    }
}
