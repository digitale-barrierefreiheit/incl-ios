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
        try checkExamples()
    }

    /// Dark mode has no barriers.
    ///
    /// - Throws: An error if the system cannot check the app.
    func testFindsNoBarriersInDarkMode() throws {
        XCUIDevice.shared.appearance = .dark
        defer { XCUIDevice.shared.appearance = .light }
        try checkExamples()
    }

    /// Lets the system check every part of every example, because it only looks at what is on the screen.
    ///
    /// - Throws: An error if the system cannot check the app.
    private func checkExamples() throws {
        continueAfterFailure = true
        let app = XCUIApplication.launched(at: .exhibition())
        try app.visitExamples { example in
            try XCTContext.runActivity(named: example) { _ in
                try app.visitParts(ofExample: example) {
                    try app.performAccessibilityAudit(for: Self.checks)
                }
            }
        }
    }
}
