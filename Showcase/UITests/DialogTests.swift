import XCTest

/// People answer a question or finish a small task, and lose nothing if they change their mind.
@MainActor
final class DialogTests: XCTestCase {
    /// Whoever cancels keeps the draft, and only the button that says so deletes it.
    func testDeletesOnlyAfterAQuestion() {
        let app = XCUIApplication.launched(at: .catalog(.dialog))
        let opener = app.example("dialog-question").element(.button, named: "Entwurf löschen")
        let notice = app.element(named: "Erledigt: Dein Entwurf ist gelöscht.")
        for (answer, deletes) in [("Abbrechen", false), ("Entwurf löschen", true)] {
            opener.tap()
            let button = app.alerts.buttons[answer]
            XCTAssert(button.waitForExistence(timeout: .patience))
            button.tap()
            XCTAssert(button.waitForNonExistence(timeout: .patience))
            XCTAssertEqual(notice.waitForExistence(timeout: deletes ? .patience : 2), deletes)
        }
    }

    /// Whoever has written before sees the answer above the keyboard, also when the app empties the field.
    func testShowsTheAnswerWhilePeopleWrite() {
        let app = XCUIApplication.launched(
            at: .exhibition(from: .dialog),
            with: XCUIApplication.largeText
        )
        app.element(.textField, named: "Text").tap()
        app.write("a")
        let opener = app.element(.button, named: "Entwurf löschen")
        XCTAssert(opener.comesIntoView())
        opener.tap()
        let button = app.alerts.buttons["Entwurf löschen"]
        XCTAssert(button.waitForExistence(timeout: .patience))
        button.tap()
        let notice = app.element(named: "Erledigt: Dein Entwurf ist gelöscht.")
        XCTAssert(notice.comesIntoView())
        XCTAssert(notice.staysInView())
    }

    /// Everybody can read what the app asks, and both answers.
    ///
    /// The system draws the dialog, and its audit does not look at it.
    ///
    /// - Throws: An error if there is no picture of the words.
    func testAsksInReadableWords() throws {
        for mode in [Start.Mode.light, .dark] {
            let app = XCUIApplication.launched(at: .exhibition(from: .dialog, mode: mode))
            app.element(.button, named: "Entwurf löschen").tap()
            let dialog = app.alerts.firstMatch
            XCTAssert(dialog.waitForExistence(timeout: .patience))
            let words = [dialog.staticTexts, dialog.buttons].flatMap(\.allElementsBoundByIndex)
            for word in words {
                XCTAssertGreaterThan(try word.contrast(), 4.5, "\(word.label) in \(mode) mode")
            }
        }
    }

    /// A task says what is missing, and people can write the answer at once.
    func testNamesWhatIsMissing() {
        let app = XCUIApplication.launched(at: .catalog(.dialog))
        app.example("dialog-task").element(.button, named: "Link einfügen").tap()
        let button = app.navigationBars.buttons["Link einfügen"]
        XCTAssert(button.waitForExistence(timeout: .patience))
        button.tap()
        let error = "Fehler: Gib die Adresse der Seite ein."
        XCTAssert(app.element(.textField, named: "Adresse der Seite, \(error)").comesIntoView())
        app.write("https://w3.org/")
        button.tap()
        XCTAssert(button.waitForNonExistence(timeout: .patience))
    }

    /// A tap on the address that the hint names as an example does not lead out of the app.
    func testStaysAtTheFieldAfterATapOnTheExample() {
        let app = XCUIApplication.launched(at: .catalog(.dialog))
        app.example("dialog-task").element(.button, named: "Link einfügen").tap()
        let field = app.element(.textField, named: "Adresse der Seite")
        XCTAssert(field.comesIntoView())
        field.coordinate(withNormalizedOffset: .zero).withOffset(CGVector(dx: 150, dy: -30)).tap()
        XCTAssertFalse(app.wait(for: .runningBackground, timeout: 3))
        app.write("https://w3.org/")
        XCTAssertEqual(field.value as? String, "https://w3.org/")
    }

    /// The words of both buttons in the bar stay whole, also with the largest text.
    func testShowsBothButtonsWithLargeText() {
        let app = XCUIApplication.launched(
            at: .exhibition(from: .dialog),
            with: XCUIApplication.largestText
        )
        app.goOn(to: "dialog-task")
        app.element(.button, named: "Link einfügen").tap()
        for name in ["Abbrechen", "Link einfügen"] {
            XCTAssert(app.navigationBars.buttons[name].comesIntoView(), "\(name) is out of view.")
        }
    }
}
