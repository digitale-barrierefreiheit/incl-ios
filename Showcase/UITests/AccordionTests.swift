import XCTest

/// People open the sections of an accordion.
@MainActor
final class AccordionTests: XCTestCase {
    /// The first question about videos, which remembers by itself whether it is open.
    private static let firstQuestion = "Wem helfen Untertitel?"

    /// The last question, of which the app remembers whether it is open.
    private static let lastQuestion = "Was steht in einem Transkript?"

    /// The first words of the answer to the first question.
    private static let firstAnswer = "Untertitel helfen Menschen"

    /// The first words of the answer to the last question.
    private static let lastAnswer = "Ein Transkript enthält"

    /// The first words of the answer between them, which is open from the start.
    private static let formerAnswer = "Eine Stimme beschreibt"

    /// A section that opens closes the former one.
    func testClosesTheFormerSection() {
        let example = XCUIApplication.launched(at: .catalog(.accordion)).example("accordion-questions")
        let openText = example.element(.staticText, named: Self.formerAnswer)
        XCTAssert(openText.waitForExistence(timeout: .patience))
        example.element(.button, named: Self.lastQuestion).tap()
        XCTAssert(example.element(.staticText, named: Self.lastAnswer).waitForExistence(timeout: .patience))
        XCTAssertFalse(openText.exists)
    }

    /// Where people compare sections, all of them stay open.
    func testLeavesSeveralSectionsOpen() {
        let example = XCUIApplication.launched(at: .catalog(.accordion)).example("accordion-multiple")
        example.element(.button, named: "Transkript").tap()
        for text in ["Alles zum Nachlesen", "Text zum Mitlesen", "Beschreibung zum Hören"] {
            XCTAssert(example.element(.staticText, named: text).waitForExistence(timeout: .patience), text)
        }
    }

    /// The title below somebody's finger stays there while a long text above it disappears.
    ///
    /// The app remembers only the open question, so that both change in the same moment.
    func testKeepsATappedTitleInItsPlace() {
        let app = XCUIApplication.launched(at: .catalog(.accordion), with: XCUIApplication.largestText)
        expectLastTitleToStay(in: app)
    }

    /// The title also stays if the section above it closes by itself, a moment later.
    func testKeepsATitleBelowASectionThatClosesByItself() {
        let app = XCUIApplication.launched(at: .catalog(.accordion), with: XCUIApplication.largestText)
        let title = app.example("accordion-questions").element(.button, named: Self.firstQuestion)
        app.scroll(to: title)
        title.tap()
        XCTAssert(app.element(.staticText, named: Self.firstAnswer).waitForExistence(timeout: .patience))
        expectLastTitleToStay(in: app)
    }

    /// Opens the last question and compares where its title stands before and after.
    ///
    /// The largest text makes sure that the page is high enough to scroll.
    ///
    /// - Parameter app: The app, in which another question is open.
    private func expectLastTitleToStay(in app: XCUIApplication) {
        let example = app.example("accordion-questions")
        let title = example.element(.button, named: Self.lastQuestion)
        app.scroll(to: title)
        let place = title.frame.minY
        title.tap()
        XCTAssert(example.element(.staticText, named: Self.lastAnswer).waitForExistence(timeout: .patience))
        XCTAssertEqual(title.frame.minY, place, accuracy: 1)
    }
}
