import XCTest

/// People use the controls, and VoiceOver knows what they have done.
@MainActor
final class ControlTests: XCTestCase {
    /// A button with a symbol alone has a name.
    func testNamesButtonsWithoutWords() {
        let app = XCUIApplication.launched(page: .button, example: "button-symbols")
        for name in ["Schließen", "Suchen", "Drucken"] {
            XCTAssert(app.buttons[name].exists, name)
        }
    }

    /// A toggle button says whether it is on.
    func testSwitchesToggleButtons() {
        let app = XCUIApplication.launched(page: .toggleButton, example: "toggle-button-check-marks")
        let italic = app.element(named: "Kursiv")
        let before = italic.value as? String
        italic.tap()
        XCTAssertNotEqual(italic.value as? String, before)
    }

    /// The chosen answer is the only one that is marked.
    func testChoosesOneAnswer() {
        let app = XCUIApplication.launched(page: .radioButton, example: "radio-button-group")
        let onSite = app.element(named: "Vor Ort")
        let video = app.element(named: "Per Videotelefonie")
        XCTAssert(video.isSelected)
        onSite.tap()
        XCTAssert(onSite.isSelected)
        XCTAssertFalse(video.isSelected)
    }

    /// The menu of a dropdown offers the answers, and the dropdown shows the chosen one.
    func testChoosesFromAMenu() {
        let app = XCUIApplication.launched(page: .dropdown, example: "dropdown-error")
        let dropdown = app.element(named: "In welchem Bundesland wohnst du?")
        dropdown.tap()
        app.buttons["Bayern"].tap()
        let showsAnswer = NSPredicate(format: "value == %@", "Bayern")
        wait(for: [expectation(for: showsAnswer, evaluatedWith: dropdown)], timeout: 5)
    }

    /// A title opens the text below it and closes it again.
    func testOpensADisclosure() {
        let app = XCUIApplication.launched(page: .disclosure, example: "disclosure-closed")
        let title = app.element(named: "Was ist eine Audiodeskription?")
        let text = app.element(.staticText, named: "Eine Stimme beschreibt")
        XCTAssertFalse(text.exists)
        title.tap()
        XCTAssert(text.waitForExistence(timeout: 5))
        title.tap()
        XCTAssert(text.waitForNonExistence(timeout: 5))
    }

    /// VoiceOver reads the whole introduction before the main content, also where both stand side by side.
    func testReadsOneColumnAfterTheOther() {
        let app = XCUIApplication.launched(page: .split, example: "split-columns")
        XCTAssert(app.staticTexts.firstMatch.waitForExistence(timeout: 5))
        let firstWords = app.staticTexts.allElementsBoundByIndex.map { $0.label.prefix(8) }
        XCTAssertEqual(firstWords, ["Unsere A", "Wir scha", "Wir unte"])
    }

    /// The words of the navigation lead to another area.
    func testOpensAnArea() {
        let app = XCUIApplication.launched(page: .navigation, example: "navigation-areas")
        app.element(.button, named: "Termine").tap()
        XCTAssert(app.element(.staticText, named: "Unsere Termine").waitForExistence(timeout: 5))
    }

    /// People can write after a tap on the question, or between the text and its frame.
    func testWritesAfterATapBesideTheText() {
        for offset in [CGVector(dx: 8, dy: -30), CGVector(dx: -8, dy: 8)] {
            let app = XCUIApplication.launched(page: .textField, example: "text-field-optional")
            let text = app.element(.textField, named: "Adresszusatz")
            text.coordinate(withNormalizedOffset: .zero).withOffset(offset).tap()
            app.typeText("Hinterhaus")
            XCTAssertEqual(text.value as? String, "Hinterhaus")
        }
    }

    /// People can close the keyboard of a text area, whose return key starts a new line.
    ///
    /// The button stands in a bar of the system, which belongs to the navigation of an app.
    func testClosesTheKeyboard() {
        let app = XCUIApplication.launched(page: .textArea)
        app.element(named: "Deine Nachricht").tap()
        let button = app.buttons["Tastatur schließen"]
        XCTAssert(button.waitForExistence(timeout: 5))
        button.tap()
        XCTAssert(app.keyboards.firstMatch.waitForNonExistence(timeout: 5))
    }
}
