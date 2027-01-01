import UIKit
import XCTest

/// What the exhibition shows: an example, or what people have opened from it.
@MainActor
struct Exhibit {
    /// The words of the line below every example, which nobody sees.
    static let lastWords = "Ende des Beispiels"

    /// The name of its picture in the manual.
    let name: String

    /// The showcase.
    let app: XCUIApplication

    /// Where it begins on the screen.
    let start: CGFloat

    /// Whether people have opened it from an example, which stands behind it.
    var isOpened = false

    /// The part of the screen that shows it, down to the line below it.
    var area: CGRect {
        CGRect(
            x: app.frame.minX,
            y: start,
            width: app.frame.width,
            height: min(end, app.frame.maxY) - start
        )
    }

    /// Where it ends, which may be below the screen.
    ///
    /// What fills the screen by itself has no line below it. What people have opened covers the line of its
    /// example, and closes if a test moves the page behind it.
    private var end: CGFloat {
        let line = app.staticTexts[Self.lastWords]
        return line.exists && !isOpened ? line.frame.minY : app.frame.maxY
    }

    /// Shows it part by part, if it is higher than the screen.
    ///
    /// - Parameter visit: What happens with each part while it is on the screen.
    /// - Throws: Whatever a visit throws.
    func visitParts(_ visit: () throws -> Void) rethrows {
        try visit()
        while end > app.frame.maxY, showsNextPart() { try visit() }
    }

    /// Moves the page up until people see the next part.
    ///
    /// On a busy machine, the movement of a finger sometimes gets lost. It is repeated then, and the test
    /// fails if the page stays where it is. Otherwise nobody would notice that the rest is missing.
    ///
    /// - Returns: Whether the page has moved.
    private func showsNextPart() -> Bool {
        let before = end
        for _ in 0..<3 where end == before { app.scrollOn() }
        XCTAssertLessThan(end, before, "The end of the example stays below the screen.")
        return end < before
    }

    /// Takes a picture of what is on the screen.
    ///
    /// - Returns: The picture as a PNG file.
    /// - Throws: An error if there is no picture.
    func picture() throws -> Data {
        let screen = try XCTUnwrap(app.screenshot().image.cgImage)
        let pixelsPerPoint = CGFloat(screen.width) / app.frame.width
        let part = area.applying(CGAffineTransform(scaleX: pixelsPerPoint, y: pixelsPerPoint))
        let picture = try XCTUnwrap(screen.cropping(to: part.integral))
        return try XCTUnwrap(UIImage(cgImage: picture).pngData())
    }
}
