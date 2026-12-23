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

    /// Lets the system check every part of every example, because it only looks at what is on the screen.
    ///
    /// - Parameter mode: Whether the examples are light or dark.
    /// - Throws: An error if the system cannot check the app.
    private func checkExamples(in mode: Start.Mode) throws {
        continueAfterFailure = true
        let app = XCUIApplication.launched(at: .exhibition(mode: mode))
        try app.visitExamples { example in
            try XCTContext.runActivity(named: example) { _ in
                try app.visitParts { try checkStage(of: app) }
            }
        }
    }

    /// Lets the system check what is on the screen.
    ///
    /// It also measures the contrast of elements of which only a piece is visible, and then takes the wrong
    /// colors. They are complete in the part before or behind this one, and count there.
    ///
    /// - Parameter app: The showcase with an example.
    /// - Throws: An error if the system cannot check the app.
    private func checkStage(of app: XCUIApplication) throws {
        let stage = app.stage
        try app.performAccessibilityAudit(for: Self.checks) { issue in
            guard issue.auditType == .contrast, let element = issue.element else { return false }
            return !stage.contains(element.frame)
        }
    }
}
