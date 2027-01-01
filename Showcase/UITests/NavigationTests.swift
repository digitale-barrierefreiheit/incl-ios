import XCTest

/// People know in which area of an app they are, and find the way to the others.
@MainActor
final class NavigationTests: XCTestCase {
    /// The words of the navigation lead to another area.
    func testOpensAnArea() {
        let app = XCUIApplication.launched(at: .exhibition(from: .navigation))
        app.element(.button, named: "Kontakt").tap()
        XCTAssert(app.element(.staticText, named: "Schreib uns").waitForExistence(timeout: .patience))
    }

    /// The buttons in the bar of a page look as usual, which is black since iOS 26.
    ///
    /// Only the current area is blue.
    ///
    /// - Throws: An error if there is no picture of the button.
    func testLeavesTheBarsOfPagesToTheSystem() throws {
        let app = XCUIApplication.launched(at: .exhibition(from: .navigation))
        app.element(.button, named: "Kontakt").tap()
        let button = app.buttons["Anrufen"]
        XCTAssert(button.waitForExistence(timeout: .patience))
        let contrast = try button.contrast()
        if #available(iOS 26, *) {
            XCTAssertGreaterThan(contrast, 18)
        } else {
            XCTAssertGreaterThan(contrast, 7)
        }
    }

    /// VoiceOver reads the name of an area with what waits there, and no number a second time.
    func testSaysHowMuchWaits() {
        let app = XCUIApplication.launched(at: .exhibition(from: .navigation))
        app.goOn(to: "navigation-count")
        let area = app.element(.button, named: "Nachrichten")
        XCTAssertEqual(area.label, "Nachrichten, 3 neue")
        XCTAssertEqual(area.value as? String ?? "", "")
    }

    /// The names of all areas stand out, also if the navigation appears in an app that is already running.
    ///
    /// - Throws: An error if there is no picture of a name.
    func testShowsReadableNames() throws {
        for mode in [Start.Mode.light, .dark] {
            let app = XCUIApplication.launched(at: .exhibition(from: .accordion, mode: mode))
            app.goOn(to: "navigation-areas")
            for name in ["Start", "Termine", "Kontakt"] {
                let contrast = try app.element(.button, named: name).contrast()
                XCTAssertGreaterThan(contrast, 7, "\(name) in \(mode) mode")
            }
        }
    }
}
