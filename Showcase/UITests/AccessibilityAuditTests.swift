import XCTest

/// Every example passes the checks with which the system finds barriers.
@MainActor
final class AccessibilityAuditTests: XCTestCase {
    /// The system checks names, contrasts, targets and letters that grow, in everything that is on the
    /// screen.
    ///
    /// - Throws: An error if the system cannot check the app.
    func testFindsNoBarriers() throws {
        continueAfterFailure = true
        for exhibit in Exhibit.all() {
            try XCTContext.runActivity(named: exhibit.name) { _ in
                let app = exhibit.launched()
                try app.visitParts(ofExample: exhibit.name) { try app.performAccessibilityAudit() }
            }
        }
    }
}
