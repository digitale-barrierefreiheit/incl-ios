import UIKit
import XCTest

/// People go through pictures and cards with buttons or a finger, and always know where they are.
@MainActor
final class CarouselTests: XCTestCase {
    /// Opens an example of the carousel.
    ///
    /// - Parameter name: The name of the example.
    /// - Returns: The showcase with the example alone on its screen.
    private func open(_ name: String) -> XCUIApplication {
        let app = XCUIApplication.launched(at: .exhibition(from: .carousel))
        app.goOn(to: name)
        return app
    }

    /// Waits until a carousel says where people are, and shows what stands there.
    ///
    /// - Parameters:
    ///   - number: The number that VoiceOver reads.
    ///   - item: The picture or the card.
    ///   - app: The showcase.
    private func wait(for number: String, showing item: XCUIElement, in app: XCUIApplication) {
        XCTAssert(app.element(named: number).waitForExistence(timeout: .patience), "\(number) is missing.")
        XCTAssert(item.comesIntoView(), "\(number) is out of view.")
    }

    /// The arrows lead one picture on and back.
    func testLeadsOnAndBack() {
        let app = open("carousel")
        let back = app.buttons["Voriges Symbol"]
        XCTAssertEqual(back.value as? String, "nicht verfügbar, Symbol 1 von 5")
        app.buttons["Nächstes Symbol"].tap()
        wait(for: "Symbol 2 von 5", showing: app.images["Untertitel"], in: app)
        XCTAssertEqual(back.value as? String ?? "", "")
        back.tap()
        wait(for: "Symbol 1 von 5", showing: app.images["Tastatur"], in: app)
    }

    /// Nothing starts anew after the last picture, and the button says why it leads nowhere.
    func testEndsWithTheLastPicture() {
        let app = open("carousel")
        let forward = app.buttons["Nächstes Symbol"]
        for number in 2...5 {
            forward.tap()
            XCTAssert(app.element(named: "Symbol \(number) von 5").waitForExistence(timeout: .patience))
        }
        XCTAssertEqual(forward.value as? String, "nicht verfügbar, Symbol 5 von 5")
        forward.tap()
        wait(for: "Symbol 5 von 5", showing: app.images["Textgröße"], in: app)
    }

    /// A finger moves the pictures too, and the list stops where people see one of them as a whole.
    func testFollowsAFinger() {
        let app = open("carousel")
        app.images["Tastatur"].swipeLeft(velocity: .slow)
        wait(for: "Symbol 2 von 5", showing: app.images["Untertitel"], in: app)
    }

    /// A finger leads back from where a button has led on, and the list does not return to the button's
    /// picture.
    func testFollowsAFingerAfterAButton() {
        let app = open("carousel")
        app.buttons["Nächstes Symbol"].tap()
        wait(for: "Symbol 2 von 5", showing: app.images["Untertitel"], in: app)
        app.images["Untertitel"].swipeRight(velocity: .slow)
        wait(for: "Symbol 1 von 5", showing: app.images["Tastatur"], in: app)
        XCTAssertFalse(app.element(named: "Symbol 2 von 5").waitForExistence(timeout: 3))
    }

    /// Whoever turns the device still sees the same picture, and also after turning it back.
    func testKeepsThePictureWhenTheDeviceTurns() {
        for example in ["carousel", "carousel-arrows-beside"] {
            let app = open(example)
            for _ in 1...3 { app.buttons["Nächstes Symbol"].tap() }
            wait(for: "Symbol 4 von 5", showing: app.images["Brailleschrift"], in: app)
            app.turn(to: .landscapeLeft)
            wait(for: "Symbol 4 von 5", showing: app.images["Brailleschrift"], in: app)
            app.turn(to: .portrait)
            wait(for: "Symbol 4 von 5", showing: app.images["Brailleschrift"], in: app)
        }
    }

    /// The number stands beside the buttons with words, where everybody sees it.
    func testCountsSlides() {
        let app = open("carousel-words")
        app.buttons["Nächste Folie"].tap()
        wait(for: "Folie 2 von 13", showing: app.staticTexts["Folie 2 von 13"], in: app)
        XCTAssert(app.images["Wo Barrieren stehen"].comesIntoView())
    }

    /// An iPad shows two cards at once, and a phone one.
    func testShowsAsManyCardsAsFit() {
        let app = open("carousel-cards")
        app.buttons["Nächster Termin"].tap()
        if UIDevice.current.userInterfaceIdiom == .pad {
            wait(for: "2 bis 3 von 5", showing: app.element(named: "Reparatur-Café"), in: app)
        } else {
            wait(for: "Termin 2 von 5", showing: app.element(named: "Lesekreis"), in: app)
        }
    }
}
