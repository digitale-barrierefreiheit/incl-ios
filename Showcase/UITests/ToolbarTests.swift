import XCTest

/// People change a line with the buttons above it, and learn why one of them does nothing.
@MainActor
final class ToolbarTests: XCTestCase {
    /// Opens the page about the toolbar.
    ///
    /// - Returns: The showcase.
    private func open() -> XCUIApplication {
        XCUIApplication.launched(at: .catalog(.toolbar))
    }

    /// Waits until a button tells VoiceOver something else.
    ///
    /// - Parameters:
    ///   - button: The button.
    ///   - value: What it tells then.
    private func wait(until button: XCUIElement, says value: String) {
        let saysValue = NSPredicate(format: "value == %@", value)
        wait(for: [expectation(for: saysValue, evaluatedWith: button)], timeout: .patience)
    }

    /// A gray button says why it does nothing, and a tap on the sentence closes it.
    func testSaysWhyAButtonDoesNothing() {
        let app = open()
        let button = app.example("toolbar-text").element(.button, named: "Wiederholen")
        XCTAssertEqual(button.value as? String, "nicht verfügbar, Es gibt nichts zu wiederholen.")
        button.tap()
        let reason = app.element(named: "Es gibt nichts zu wiederholen.")
        XCTAssert(reason.waitForExistence(timeout: .patience))
        reason.tap()
        XCTAssert(reason.waitForNonExistence(timeout: .patience))
    }

    /// Whoever presses twice out of habit reads the reason, too.
    func testShowsTheReasonAfterADoubleTap() {
        let app = open()
        app.example("toolbar-text").element(.button, named: "Wiederholen").doubleTap()
        let reason = app.element(named: "Es gibt nichts zu wiederholen.")
        XCTAssert(reason.comesIntoView())
        XCTAssert(reason.staysInView())
    }

    /// A step back changes the line, and opens the way on.
    func testGoesBackAndForth() {
        let example = open().example("toolbar-text")
        let (bold, redo) = (example.element(named: "Fett"), example.element(.button, named: "Wiederholen"))
        let before = bold.value as? String ?? ""
        example.element(.button, named: "Rückgängig").tap()
        wait(until: redo, says: "")
        XCTAssertNotEqual(bold.value as? String, before)
        redo.tap()
        wait(until: bold, says: before)
    }

    /// A gray button that is on says both.
    func testSaysThatAGrayButtonIsOn() {
        let example = open().example("toolbar-text")
        example.element(named: "Überschrift").tap()
        wait(
            until: example.element(named: "Fett"),
            says: "eingeschaltet, nicht verfügbar, Überschriften sind immer fett."
        )
    }
}
