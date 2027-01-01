import XCTest

/// The notice that answers an action comes into view, unless people have gone on to something else.
@MainActor
final class NoticeTests: XCTestCase {
    /// What VoiceOver calls the notice after a failed attempt.
    private static let failure = "Fehler: Der Antrag wurde nicht gesendet."

    /// Opens the form at the end of the page, so that the notice has no room below its button.
    ///
    /// - Parameter settings: What is different from an ordinary device.
    /// - Returns: The showcase, and the form in it.
    private func openForm(with settings: [String] = []) -> (app: XCUIApplication, form: XCUIElement) {
        let app = XCUIApplication.launched(at: .catalog(.notice), with: settings)
        let form = app.example("notice-answer")
        app.scrollOn(until: form.buttons["Antrag absenden"])
        return (app, form)
    }

    /// People see the whole notice and the button that they have pressed.
    func testShowsTheNoticeWithItsButton() {
        let (_, form) = openForm()
        let button = form.buttons["Antrag absenden"]
        button.tap()
        XCTAssert(form.buttons["Noch einmal senden"].comesIntoView())
        XCTAssert(form.element(named: Self.failure).comesIntoView())
        XCTAssert(button.comesIntoView())
    }

    /// People see the whole notice and the field in which they have pressed the return key.
    func testShowsTheNoticeWithItsField() {
        let (app, form) = openForm()
        let field = form.element(.textField, named: "Name")
        field.tap()
        app.write("\n")
        XCTAssert(form.buttons["Noch einmal senden"].comesIntoView())
        XCTAssert(field.comesIntoView())
    }

    /// People see where a notice begins that is higher than the screen.
    func testShowsTheBeginningOfAHighNotice() {
        let (app, form) = openForm(with: XCUIApplication.largestText)
        form.buttons["Antrag absenden"].tap()
        let title = form.element(named: Self.failure)
        XCTAssert(title.comesIntoView())
        XCTAssertGreaterThanOrEqual(title.frame.minY, app.navigationBars.firstMatch.frame.maxY)
    }

    /// People see how often they have tried, and at last that it has worked.
    func testShowsTheAnswerToEachAttempt() {
        let (_, form) = openForm()
        form.buttons["Antrag absenden"].tap()
        let button = form.buttons["Noch einmal senden"]
        XCTAssert(button.comesIntoView())
        button.tap()
        let secondFailure = "Fehler: Der Antrag wurde wieder nicht gesendet (Versuch\u{A0}2)."
        XCTAssert(form.element(named: secondFailure).comesIntoView())
        button.tap()
        XCTAssert(form.element(named: "Erledigt: Dein Antrag ist angekommen.").comesIntoView())
    }

    /// Whoever scrolls while they wait stays where they are.
    func testLeavesThePageToPeopleWhoScroll() {
        let (app, form) = openForm(with: Connection.slow(seconds: 15))
        form.buttons["Antrag absenden"].tap()
        app.swipeDown()
        XCTAssert(form.element(named: Self.failure).staysOutOfView())
    }

    /// Whoever goes back to the beginning of the page while they wait stays there.
    func testLeavesThePageToPeopleWhoReturn() {
        let (app, form) = openForm(with: Connection.slow(seconds: 15))
        form.buttons["Antrag absenden"].tap()
        app.returnToBeginning(awayFrom: form.buttons["Antrag absenden"])
        XCTAssert(form.element(named: Self.failure).staysOutOfView())
    }

    /// Whoever writes while they wait stays in their field.
    func testLeavesThePageToPeopleWhoWrite() {
        let (_, form) = openForm(with: Connection.slow(seconds: 15))
        form.buttons["Antrag absenden"].tap()
        form.element(.textField, named: "Name").tap()
        XCTAssert(form.buttons["Noch einmal senden"].staysOutOfView())
    }

    /// Whoever has deleted a file reads that in its place, and can take it back.
    func testTakesBackADeletion() {
        let app = XCUIApplication.launched(at: .catalog(.notice))
        let files = app.example("notice-deleted")
        let button = files.buttons["Einladung zum Vortrag löschen"]
        app.scrollOn(until: button)
        button.tap()
        let notice = files.element(named: "Erledigt: Die Datei „Einladung zum Vortrag“ ist gelöscht.")
        XCTAssert(notice.waitForExistence(timeout: .patience))
        app.scrollOn(until: files.buttons["Rückgängig machen"])
        files.buttons["Rückgängig machen"].tap()
        XCTAssert(notice.waitForNonExistence(timeout: .patience))
        XCTAssert(button.exists)
    }

    /// People see the whole notice below the setting that they have changed, also in a list.
    ///
    /// Large text makes the list higher than the screen. Of the row, only the switch answers a tap.
    func testShowsTheNoticeOfASwitch() {
        let app = XCUIApplication.launched(at: .catalog(.settings), with: XCUIApplication.largeText)
        let setting = app.switches["Töne"]
        app.scrollOn(until: setting)
        setting.switches.firstMatch.tap()
        XCTAssert(app.element(named: "Wir konnten die Änderung nicht speichern.").comesIntoView())
        XCTAssert(app.element(named: "Fehler: Töne sind weiterhin aus.").comesIntoView())
    }

    /// People see the whole notice below the dropdown in which they have changed a setting.
    func testShowsTheNoticeOfADropdown() {
        let app = XCUIApplication.launched(at: .catalog(.dropdown))
        let setting = app.element(.button, named: "Erinnerung an Termine")
        app.scrollOn(until: setting)
        setting.tap()
        app.buttons["Nie"].tap()
        XCTAssert(app.element(named: "Wir konnten die Änderung nicht speichern.").comesIntoView())
        XCTAssert(app.element(named: "Fehler: Wir erinnern dich weiterhin").comesIntoView())
    }
}
