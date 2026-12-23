import UIKit
import XCTest

/// The way through the exhibition, where every example has the screen for itself.
extension XCUIApplication {
    /// The part of the screen that shows the example, between the button above it and the line below it.
    var stage: CGRect {
        let start = nextButton.frame.maxY
        let end = min(endOfExample, frame.maxY)
        return CGRect(x: frame.minX, y: start, width: frame.width, height: end - start)
    }

    /// The button that leads to the next example.
    private var nextButton: XCUIElement {
        buttons["Nächstes Beispiel"]
    }

    /// The name of the example that is on the screen.
    private var exampleName: String {
        let example = descendants(matching: .any)
            .matching(NSPredicate(format: "identifier BEGINSWITH %@", Self.examplePrefix))
            .firstMatch
        XCTAssert(example.waitForExistence(timeout: .patience), "There is no example on the screen.")
        return String(example.identifier.dropFirst(Self.examplePrefix.count))
    }

    /// Where the example ends, which may be below the screen.
    ///
    /// An example that fills the screen by itself has no line below it.
    private var endOfExample: CGFloat {
        let line = staticTexts["Ende des Beispiels"]
        return line.exists ? line.frame.minY : frame.maxY
    }

    /// Goes through the exhibition from the first example to the last one.
    ///
    /// - Parameter visit: What happens with each example, which it gets by its name.
    /// - Throws: Whatever a visit throws.
    func visitExamples(_ visit: (String) throws -> Void) rethrows {
        try visit(exampleName)
        while nextButton.isEnabled {
            nextButton.tap()
            try visit(exampleName)
        }
    }

    /// Goes on to an example that stands behind the one on the screen.
    ///
    /// - Parameter name: The name of the example.
    func goOn(to name: String) {
        while exampleName != name, nextButton.isEnabled { nextButton.tap() }
    }

    /// Shows the example part by part, if it is higher than the screen.
    ///
    /// - Parameter visit: What happens with each part while it is on the screen.
    /// - Throws: Whatever a visit throws.
    func visitParts(_ visit: () throws -> Void) rethrows {
        try visit()
        while endOfExample > frame.maxY, showsNextPart() { try visit() }
    }

    /// Moves the page up until people see the next part of the example.
    ///
    /// On a busy machine, the movement of a finger sometimes gets lost. It is repeated then, and the test
    /// fails if the page stays where it is. Otherwise nobody would notice that the rest is missing.
    ///
    /// - Returns: Whether the page has moved.
    private func showsNextPart() -> Bool {
        let end = endOfExample
        for _ in 0..<3 where endOfExample == end { scrollOn() }
        XCTAssertLessThan(endOfExample, end, "The end of the example stays below the screen.")
        return endOfExample < end
    }

    /// Takes a picture of the example, or of the part of it that is on the screen.
    ///
    /// - Returns: The picture as a PNG file.
    /// - Throws: An error if there is no picture.
    func pictureOfStage() throws -> Data {
        let screen = try XCTUnwrap(screenshot().image.cgImage)
        let pixelsPerPoint = CGFloat(screen.width) / frame.width
        let part = stage.applying(CGAffineTransform(scaleX: pixelsPerPoint, y: pixelsPerPoint))
        let picture = try XCTUnwrap(screen.cropping(to: part.integral))
        return try XCTUnwrap(UIImage(cgImage: picture).pngData())
    }
}
