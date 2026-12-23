import XCTest

/// Headings tell people who listen what they tell people who look.
@MainActor
final class HeadingTests: XCTestCase {
    /// VoiceOver reads a long word as a whole, also where hyphens spread it over several lines.
    func testReadsLongWordsAsAWhole() {
        let app = XCUIApplication.launched(at: .catalog(.heading))
        let heading = app.staticTexts["Änderung des Behindertengleichstellungsgesetzes"]
        XCTAssert(heading.waitForExistence(timeout: .patience))
    }
}
