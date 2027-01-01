import XCTest

/// What opens above a page is as easy to read as the page itself.
@MainActor
final class PopoverTests: XCTestCase {
    /// A popover that opens from a dark band does not take its white words onto a light ground.
    ///
    /// - Throws: An error if there is no picture of the words.
    func testShowsDarkWordsAboveADarkBand() throws {
        let app = XCUIApplication.launched(at: .exhibition(from: .popover))
        app.goOn(to: "popover-on-emphasis")
        app.element(.button, named: "Was ist Audiodeskription?").tap()
        let words = app.element(.staticText, named: "Bei einer Audiodeskription")
        XCTAssert(words.comesIntoView())
        XCTAssertGreaterThan(try words.contrast(), 7)
    }

    /// A popover is as high as its text, so that nobody has to scroll it.
    ///
    /// On a phone, it is a sheet that is as high as the screen.
    func testShowsAWholeText() {
        let (app, words) = openExplanation()
        let popover = app.popovers.firstMatch
        XCTAssert((popover.exists ? popover : app).frame.contains(words.frame))
    }

    /// If the letters are very large, an iPad still shows the whole text, while people on a phone scroll to
    /// its end.
    func testLeadsToTheEndOfALargeText() {
        let (app, words) = openExplanation(with: XCUIApplication.largestText)
        let popover = app.popovers.firstMatch
        if popover.exists {
            XCTAssert(popover.frame.contains(words.frame))
        } else {
            app.scrollOn()
            XCTAssert(words.endComesIntoView())
        }
    }

    /// People see in a video what they have just set for it, however they hold their iPad.
    ///
    /// - Throws: A reason to do nothing on a phone, where a sheet covers the lower half of the screen.
    func testLeavesTheVideoFree() throws {
        try XCTSkipIf(UIDevice.current.userInterfaceIdiom == .phone, "A phone has no popovers.")
        let app = XCUIApplication.launched(at: .exhibition(from: .popover))
        let caption = app.element(.staticText, named: "Zuerst schreibst du auf")
        for orientation in [UIDeviceOrientation.landscapeLeft, .portrait] {
            app.turn(to: orientation)
            app.element(.button, named: "Untertitel einstellen").tap()
            XCTAssert(app.buttons["Fertig"].waitForExistence(timeout: .patience))
            XCTAssertFalse(app.popovers.firstMatch.frame.intersects(caption.frame))
            app.buttons["Fertig"].tap()
            XCTAssert(app.popovers.firstMatch.waitForNonExistence(timeout: .patience))
        }
    }

    /// Opens the explanation of a word above its page.
    ///
    /// - Parameter settings: What people have set on their device.
    /// - Returns: The app, and the words of the explanation.
    private func openExplanation(
        with settings: [String] = []
    ) -> (app: XCUIApplication, words: XCUIElement) {
        let app = XCUIApplication.launched(at: .exhibition(from: .popover), with: settings)
        app.goOn(to: "popover-explanation")
        app.element(.button, named: "Was ist Audiodeskription?").tap()
        let words = app.element(.staticText, named: "Bei einer Audiodeskription")
        XCTAssert(words.waitForExistence(timeout: .patience))
        return (app, words)
    }
}
