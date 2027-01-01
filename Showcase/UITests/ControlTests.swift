import XCTest

/// People use the controls, and VoiceOver knows what they have done.
@MainActor
final class ControlTests: XCTestCase {
    /// A button with a symbol alone has a name.
    func testNamesButtonsWithoutWords() {
        let example = XCUIApplication.launched(at: .catalog(.button)).example("button-symbols")
        for name in ["Schließen", "Suchen", "Drucken"] {
            XCTAssert(example.buttons[name].exists, name)
        }
    }

    /// A toggle button says whether it is on.
    func testSwitchesToggleButtons() {
        let app = XCUIApplication.launched(at: .catalog(.toggleButton))
        let italic = app.example("toggle-button-check-marks").element(named: "Kursiv")
        let before = italic.value as? String
        italic.tap()
        XCTAssertNotEqual(italic.value as? String, before)
    }

    /// The chosen answer is the only one that is marked.
    func testChoosesOneAnswer() {
        let example = XCUIApplication.launched(at: .catalog(.radioButton)).example("radio-button-group")
        let onSite = example.element(named: "Vor Ort")
        let video = example.element(named: "Per Videotelefonie")
        XCTAssert(video.isSelected)
        onSite.tap()
        XCTAssert(onSite.isSelected)
        XCTAssertFalse(video.isSelected)
    }

    /// The menu of a dropdown offers the answers, and the dropdown shows the chosen one.
    func testChoosesFromAMenu() {
        let app = XCUIApplication.launched(at: .catalog(.dropdown))
        let dropdown = app.example("dropdown-error").element(.button, named: "In welchem Bundesland")
        dropdown.tap()
        app.buttons["Bayern"].tap()
        let showsAnswer = NSPredicate(format: "value == %@", "Bayern")
        wait(for: [expectation(for: showsAnswer, evaluatedWith: dropdown)], timeout: .patience)
    }

    /// A title opens the text below it and closes it again, and VoiceOver knows which of both it has done.
    ///
    /// From iOS 27 on, the system tells it in its own words, which no test can see.
    func testOpensADisclosure() {
        let example = XCUIApplication.launched(at: .catalog(.disclosure)).example("disclosure-closed")
        let title = example.element(.button, named: "Was ist eine Audiodeskription?")
        let text = example.element(.staticText, named: "Eine Stimme beschreibt")
        XCTAssertFalse(text.exists)
        if #unavailable(iOS 27) { XCTAssertEqual(title.value as? String, "zugeklappt") }
        title.tap()
        XCTAssert(text.waitForExistence(timeout: .patience))
        if #unavailable(iOS 27) { XCTAssertEqual(title.value as? String, "aufgeklappt") }
        title.tap()
        XCTAssert(text.waitForNonExistence(timeout: .patience))
    }

    /// VoiceOver reads the whole introduction before the main content, also where both stand side by side.
    func testReadsOneColumnAfterTheOther() {
        let app = XCUIApplication.launched(at: .exhibition(from: .split))
        let texts = app.example("split-columns").staticTexts
        XCTAssert(texts.firstMatch.waitForExistence(timeout: .patience))
        let firstWords = texts.allElementsBoundByIndex.map { $0.label.prefix(8) }
        XCTAssertEqual(firstWords, ["Unsere A", "Wir scha", "Wir unte"])
    }

    /// People can write after a tap on the question, or between the text and its frame.
    func testWritesAfterATapBesideTheText() {
        for offset in [CGVector(dx: 8, dy: -30), CGVector(dx: -8, dy: 8)] {
            let app = XCUIApplication.launched(at: .catalog(.textField))
            let text = app.element(.textField, named: "Adresszusatz")
            text.coordinate(withNormalizedOffset: .zero).withOffset(offset).tap()
            app.write("Hinterhaus")
            XCTAssertEqual(text.value as? String, "Hinterhaus")
        }
    }

    /// A tap on an address in the words of a control means the control, and does not lead out of the app.
    func testMeansTheControlWithATapOnAnAddress() {
        let app = XCUIApplication.launched(at: .exhibition(from: .link))
        app.goOn(to: "link-none")
        let copy = app.element(named: "Kopie an info@example.org")
        XCTAssert(copy.comesIntoView())
        copy.coordinate(withNormalizedOffset: .zero).withOffset(CGVector(dx: 140, dy: 22)).tap()
        XCTAssertEqual(copy.value as? String, "1")
        let send = app.element(.button, named: "An name@example.org senden")
        send.coordinate(withNormalizedOffset: .zero).withOffset(CGVector(dx: 100, dy: 22)).tap()
        XCTAssert(app.element(named: "Die Einladung ist unterwegs.").waitForExistence(timeout: .patience))
    }

    /// The page follows the first finger that starts on a text area, which fills most of a phone with the
    /// largest text.
    func testScrollsWithAFingerOnATextArea() {
        let app = XCUIApplication.launched(at: .catalog(.textArea), with: XCUIApplication.largestText)
        let field = app.element(.textField, named: "Deine Nachricht")
        app.scroll(to: field)
        let start = field.frame.minY
        let finger = field.coordinate(withNormalizedOffset: .zero).withOffset(CGVector(dx: 60, dy: 40))
        let goal = finger.withOffset(CGVector(dx: 0, dy: -200))
        finger.press(forDuration: 0, thenDragTo: goal, withVelocity: .default, thenHoldForDuration: 0)
        XCTAssertLessThan(field.frame.minY, start - 100)
    }
}
