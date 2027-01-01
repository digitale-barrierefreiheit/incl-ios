import XCTest

/// People see the whole field in which they write, and can close the keyboard.
@MainActor
final class KeyboardTests: XCTestCase {
    /// A field for a single line comes above the keyboard, although it has stood where the keyboard opens.
    func testShowsTheWholeField() {
        let app = XCUIApplication.launched(at: .catalog(.notice))
        let form = app.example("notice-answer")
        app.scrollOn(until: form.buttons["Antrag absenden"])
        let field = form.element(.textField, named: "Name")
        field.tap()
        app.write("a")
        XCTAssert(field.comesIntoViewWithItsRing())
    }

    /// So does a text area with all its lines and the count below it, not only the line in which people
    /// write.
    func testShowsTheWholeTextArea() {
        let app = XCUIApplication.launched(at: .catalog(.textArea))
        let field = app.element(.textField, named: "Alternativtext")
        field.tap()
        app.write("a")
        XCTAssert(field.comesIntoViewWithItsRing())
        XCTAssert(app.staticTexts["Noch 20 Zeichen"].comesIntoView())
    }

    /// The page follows a text that gets longer, or the new lines would disappear behind the keyboard.
    func testFollowsAGrowingText() {
        let app = XCUIApplication.launched(at: .catalog(.textArea))
        let field = app.element(.textField, named: "Alternativtext")
        field.coordinate(withNormalizedOffset: CGVector(dx: 0.9, dy: 0.9)).tap()
        app.write(String(repeating: "\n", count: 20))
        XCTAssert(app.staticTexts["Noch 1 Zeichen"].comesIntoView())
    }

    /// The page also follows a long word that moves into a new line only when most of it is written.
    ///
    /// People then write near the right edge. Beside the sidebar of an iPad, UIKit takes this for a place
    /// outside of the page.
    func testFollowsAWordIntoANewLine() {
        let app = startedMessage(with: XCUIApplication.largestText)
        app.write(String(repeating: "\n", count: 10) + "Mehr zur Barrierefreiheit")
        XCTAssert(app.element(.textField, named: "Deine Nachricht").endComesIntoView())
    }

    /// The tab key of a connected keyboard leads to the next field, and with the shift key back.
    ///
    /// It writes nothing. Whoever uses only a keyboard would not get out of the text area otherwise.
    func testLeavesATextAreaWithTheTabKey() {
        let app = startedMessage()
        app.typeKey(.tab, modifierFlags: [])
        app.write("x")
        XCTAssertEqual(unusualCharacters(of: "Alternativtext", in: app), "x")
        app.typeKey(.tab, modifierFlags: .shift)
        app.write("x")
        XCTAssertEqual(unusualCharacters(of: "Deine Nachricht", in: app), "x")
    }

    /// People can close the keyboard of a text area, whose return key starts a new line.
    ///
    /// The button stands in a bar of the system, which belongs to the navigation of an app.
    func testClosesTheKeyboard() {
        let app = startedMessage()
        app.keyboardCloser.tap()
        XCTAssert(app.keyboards.firstMatch.waitForNonExistence(timeout: .patience))
    }

    /// The words of this button grow with the text, and all of them stand on the screen.
    ///
    /// The bar of the system holds a single line. It does not grow, and lets its words grow only a little.
    func testShowsAllWordsOfTheButton() {
        let usualWidth = startedMessage().keyboardCloser.frame.width
        let app = startedMessage(with: XCUIApplication.largestText)
        XCTAssertGreaterThan(app.keyboardCloser.frame.width, usualWidth * 1.5)
        XCTAssert(app.frame.contains(app.keyboardCloser.frame))
    }

    /// Finds what a text contains although the examples of the showcase do not.
    ///
    /// - Parameters:
    ///   - name: The question of the text area.
    ///   - app: The showcase.
    /// - Returns: Every letter „x“ and every tab.
    private func unusualCharacters(of name: String, in app: XCUIApplication) -> String {
        let text = app.element(.textField, named: name).value as? String ?? ""
        return text.filter { "x\t".contains($0) }
    }

    /// Begins to write a message.
    ///
    /// - Parameter settings: What is different from an ordinary device, such as the text size.
    /// - Returns: The showcase with the button that closes the keyboard.
    private func startedMessage(with settings: [String] = []) -> XCUIApplication {
        let app = XCUIApplication.launched(at: .catalog(.textArea), with: settings)
        app.element(named: "Deine Nachricht").tap()
        XCTAssert(app.keyboardCloser.waitForExistence(timeout: .patience))
        return app
    }
}
