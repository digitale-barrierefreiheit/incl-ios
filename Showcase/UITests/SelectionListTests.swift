import XCTest

/// People choose their languages from a long list on a page of its own.
@MainActor
final class SelectionListTests: XCTestCase {
    /// The question whose answers stand in the list.
    private static let question = "Welche Sprachen kannst du?"

    /// The room at the start of the search for its black symbol, and for the blue caret of people who write.
    private static let roomBeforePrompt: CGFloat = 46

    /// Opens the list with all languages.
    ///
    /// - Returns: The showcase.
    private func openList() -> XCUIApplication {
        let app = XCUIApplication.launched(at: .exhibition(from: .selectionList))
        app.element(.button, named: Self.question).tap()
        XCTAssert(app.staticTexts["29 Sprachen, 2 ausgewählt"].waitForExistence(timeout: .patience))
        return app
    }

    /// The form shows at once what people have chosen in the list, in the order of the list.
    func testTakesTheChoiceIntoTheForm() {
        let app = openList()
        app.element(named: "Dänisch").tap()
        app.navigationBars.buttons.firstMatch.tap()
        let field = app.element(.button, named: Self.question)
        XCTAssert(field.waitForExistence(timeout: .patience))
        XCTAssertEqual(field.value as? String, "Dänisch, Deutsch, Englisch")
    }

    /// Whoever taps the same place twice takes the choice back, because no row moves.
    func testMovesNoRow() {
        let app = openList()
        let row = app.element(named: "Dänisch")
        let place = row.frame
        row.tap()
        XCTAssert(app.staticTexts["29 Sprachen, 3 ausgewählt"].waitForExistence(timeout: .patience))
        XCTAssertEqual(row.frame, place)
        row.tap()
        XCTAssert(app.staticTexts["29 Sprachen, 2 ausgewählt"].waitForExistence(timeout: .patience))
    }

    /// People can read what the search is for, however they hold the device.
    ///
    /// The prompt is the only name of the field that they see. The system writes it in a pale gray.
    ///
    /// - Throws: An error if there is no picture of the field.
    func testShowsWhatTheSearchIsFor() throws {
        let app = openList()
        let field = app.searchFields.firstMatch
        for orientation in [UIDeviceOrientation.portrait, .landscapeLeft, .portrait] {
            app.turn(to: orientation)
            XCTAssert(field.comesIntoView())
            XCTAssertGreaterThan(try field.contrast(without: Self.roomBeforePrompt), 6)
        }
    }

    /// People can also read it after they have deleted what they searched for.
    ///
    /// - Throws: An error if there is no picture of the field.
    func testShowsAgainWhatTheSearchIsFor() throws {
        let app = openList()
        let field = app.searchFields.firstMatch
        field.tap()
        app.write("dan")
        XCTAssert(app.staticTexts["1 Sprache gefunden"].waitForExistence(timeout: .patience))
        app.write(String(repeating: XCUIKeyboardKey.delete.rawValue, count: 3))
        XCTAssert(app.staticTexts["29 Sprachen, 2 ausgewählt"].waitForExistence(timeout: .patience))
        XCTAssertGreaterThan(try field.contrast(without: Self.roomBeforePrompt), 6)
    }

    /// The search finds a language without its umlaut, and nobody loses sight of what they have chosen.
    func testFindsALanguage() {
        let app = openList()
        app.searchFields.firstMatch.tap()
        app.write("dan")
        XCTAssert(app.staticTexts["1 Sprache gefunden"].waitForExistence(timeout: .patience))
        XCTAssert(app.element(named: "Schon ausgewählt:").isInView)
        app.element(named: "Dänisch").tap()
        XCTAssertEqual(app.searchFields.firstMatch.value as? String, "dan")
    }

    /// Whoever has scrolled down before sees what fits from its beginning, and without a search everything.
    func testBeginsEverySearchAtTheTop() {
        let app = openList()
        app.scrollOn(until: app.element(named: "Ungarisch"))
        app.searchFields.firstMatch.tap()
        app.write("isch")
        XCTAssert(app.staticTexts["27 Sprachen gefunden"].comesIntoView())
        XCTAssert(app.element(named: "Arabisch").comesIntoView())
        app.write(String(repeating: XCUIKeyboardKey.delete.rawValue, count: 4))
        XCTAssert(app.staticTexts["29 Sprachen, 2 ausgewählt"].comesIntoView())
    }

    /// If nothing fits, the page says so.
    func testSaysThatNothingFits() {
        let app = openList()
        app.searchFields.firstMatch.tap()
        app.write("xyz")
        XCTAssert(app.staticTexts["Nichts gefunden"].waitForExistence(timeout: .patience))
    }
}
