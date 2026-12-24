import XCTest

/// People open the sections of an accordion.
@MainActor
final class AccordionTests: XCTestCase {
    /// The last question about videos.
    private static let lastQuestion = "Was steht in einem Transkript?"

    /// The first words of its answer.
    private static let lastAnswer = "Ein Transkript enthält"

    /// The first words of the answer before it, which is open from the start.
    private static let formerAnswer = "Eine Stimme beschreibt"

    /// A section that opens closes the former one.
    func testClosesTheFormerSection() {
        let example = XCUIApplication.launched(at: .catalog(.accordion)).example("accordion-questions")
        let openText = example.element(.staticText, named: Self.formerAnswer)
        XCTAssert(openText.waitForExistence(timeout: .patience))
        example.element(named: Self.lastQuestion).tap()
        XCTAssert(example.element(.staticText, named: Self.lastAnswer).waitForExistence(timeout: .patience))
        XCTAssertFalse(openText.exists)
    }

    /// Where people compare sections, all of them stay open.
    func testLeavesSeveralSectionsOpen() {
        let example = XCUIApplication.launched(at: .catalog(.accordion)).example("accordion-multiple")
        example.element(named: "Transkript").tap()
        for text in ["Alles zum Nachlesen", "Text zum Mitlesen", "Beschreibung zum Hören"] {
            XCTAssert(example.element(.staticText, named: text).waitForExistence(timeout: .patience), text)
        }
    }

    /// The title below somebody's finger stays there while a long text above it disappears.
    ///
    /// The largest text makes sure that the page is high enough to scroll.
    func testKeepsATappedTitleInItsPlace() {
        let app = XCUIApplication.launched(at: .catalog(.accordion), with: XCUIApplication.largestText)
        let example = app.example("accordion-questions")
        let title = example.element(named: Self.lastQuestion)
        app.scroll(to: title)
        let place = title.frame.minY
        title.tap()
        XCTAssert(example.element(.staticText, named: Self.lastAnswer).waitForExistence(timeout: .patience))
        XCTAssertEqual(title.frame.minY, place, accuracy: 1)
    }
}
