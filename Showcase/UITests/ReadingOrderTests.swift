import XCTest

/// Whoever listens to a page hears first everything about one thing, and then about the next one.
@MainActor
final class ReadingOrderTests: XCTestCase {
    /// VoiceOver reads the words below a picture right after it, and not after all pictures beside it.
    ///
    /// - Throws: An error if the carousel does not exist.
    func testReadsACaptionAfterItsPicture() throws {
        let app = XCUIApplication.launched(at: .exhibition(from: .carousel))
        app.goOn(to: "carousel")
        try expect("Viele Menschen bedienen alles mit der Tastatur.", after: "Tastatur", in: app)
        try expect("Untertitel helfen auch dort, wo es laut ist.", after: "Untertitel", in: app)
    }

    /// The same goes for cards that stand side by side on an iPad.
    ///
    /// - Throws: An error if the cards do not exist.
    func testReadsATextAfterItsTitle() throws {
        let app = XCUIApplication.launched(at: .exhibition(from: .card))
        app.goOn(to: "card-plain")
        try expect("Für alles, was gedruckt wird", after: "Facit", in: app)
        try expect("Für alles am Bildschirm", after: "Inter", in: app)
    }

    /// VoiceOver reads all words of a tip before the button that closes it, and then what stands below.
    ///
    /// - Throws: An error if the tip does not exist.
    func testReadsATipBeforeItsButton() throws {
        let app = XCUIApplication.launched(at: .exhibition(from: .callout))
        let title = "Neu: Termine als Kalender ansehen"
        let words = "Im Kalender siehst du einen ganzen Monat auf einmal."
        let button = "Hinweis schließen"
        try expect(title, after: "Nächstes Beispiel", in: app)
        try expect(words, after: title, in: app)
        try expect(button, after: words, in: app)
        try expect("Termine zeigen als", after: button, in: app)
    }

    /// Finds out what VoiceOver reads after something else.
    ///
    /// - Parameters:
    ///   - words: How the words begin that belong to it.
    ///   - name: What it is called.
    ///   - app: The showcase.
    /// - Throws: An error if it does not exist.
    private func expect(_ words: String, after name: String, in app: XCUIApplication) throws {
        let names = try app.namesInOrder()
        let place = try XCTUnwrap(names.firstIndex(of: name), "\(name) is missing.")
        let next = names[place + 1]
        XCTAssert(next.hasPrefix(words), "After \(name) comes \(next).")
    }
}
