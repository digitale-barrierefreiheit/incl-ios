import XCTest

/// People change how they look at an app, and everything in it follows.
@MainActor
final class ViewingTests: XCTestCase {
    /// Larger text also reaches the menu of a dropdown, which the system draws.
    func testEnlargesMenus() {
        let app = XCUIApplication.launched(at: .catalog(.dropdown))
        let usual = heightOfAnswer(in: app)
        app.buttons["Darstellung"].tap()
        app.buttons["Sehr große Schrift"].tap()
        XCTAssertGreaterThan(heightOfAnswer(in: app), usual)
    }

    /// Opens a dropdown, measures one of its answers and chooses it, which closes the dropdown again.
    ///
    /// - Parameter app: The app on the page about dropdowns.
    /// - Returns: The height of the answer.
    private func heightOfAnswer(in app: XCUIApplication) -> CGFloat {
        app.example("dropdown-chosen").element(.button, named: "In welchem Bundesland").tap()
        let answer = app.buttons["Bayern"]
        XCTAssert(answer.waitForExistence(timeout: .patience))
        let height = answer.frame.height
        answer.tap()
        return height
    }
}
