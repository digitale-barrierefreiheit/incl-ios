import XCTest

/// People learn what still goes on, how far it is and how it ends.
@MainActor
final class ProgressTests: XCTestCase {
    /// The sentence of the loading sign.
    private static let sentence = "Die Termine werden geladen."

    /// Opens the page about progress.
    ///
    /// - Parameters:
    ///   - name: The name of the example that the test uses.
    ///   - button: The words of the button with which it begins.
    ///   - seconds: How many seconds each answer takes.
    /// - Returns: The example, after somebody has pressed its button.
    private func start(_ name: String, with button: String, waiting seconds: Int) -> XCUIElement {
        let app = XCUIApplication.launched(at: .catalog(.progress), with: Connection.slow(seconds: seconds))
        let example = app.example(name)
        app.scrollOn(until: example.buttons[button])
        example.buttons[button].tap()
        return example
    }

    /// A sign says what loads and that it takes longer, and then makes room for the content.
    func testSaysWhatLoads() {
        let example = start("progress-events", with: "Termine laden", waiting: 20)
        let sign = example.element(named: Self.sentence)
        XCTAssert(sign.waitForExistence(timeout: .patience))
        let slowSign = example.element(named: "\(Self.sentence) Das dauert länger als sonst.")
        XCTAssert(slowSign.waitForExistence(timeout: .patience))
        XCTAssert(example.element(named: "Mitgliederversammlung").waitForExistence(timeout: .patience))
        XCTAssert(sign.waitForNonExistence(timeout: .patience))
    }

    /// Whoever stops an upload finds the button again that starts it.
    func testStopsAnUpload() {
        let example = start("progress-upload", with: "Dateien hochladen", waiting: 20)
        let bar = example.element(named: "Deine Dateien werden hochgeladen")
        XCTAssert(bar.waitForExistence(timeout: .patience))
        XCTAssertEqual(bar.value as? String, "0 von 8 Dateien")
        example.element(.button, named: "Abbrechen").tap()
        XCTAssert(example.buttons["Dateien hochladen"].waitForExistence(timeout: .patience))
        XCTAssertFalse(bar.exists)
    }
}
