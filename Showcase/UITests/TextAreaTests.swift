import XCTest

/// A text area that waits for another answer says so, and is there as soon as people need it.
@MainActor
final class TextAreaTests: XCTestCase {
    /// VoiceOver says that people cannot use the text area, until they have given the other answer.
    func testWaitsForAnotherAnswer() {
        let example = XCUIApplication.launched(at: .exhibition(from: .textArea))
        example.goOn(to: "text-area-disabled")
        let area = example.element(.textField, named: "Welche Unterstützung brauchst du?")
        XCTAssertFalse(area.isEnabled)
        example.element(named: "Ich brauche vor Ort Unterstützung").tap()
        XCTAssert(area.wait(for: \.isEnabled, toEqual: true, timeout: .patience))
        area.tap()
        example.write("Ein Platz in der ersten Reihe")
        XCTAssertEqual(area.value as? String, "Ein Platz in der ersten Reihe")
    }
}
