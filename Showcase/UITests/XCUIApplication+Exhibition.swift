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
        XCTAssert(example.waitForExistence(timeout: 10), "There is no example on the screen.")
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

    /// Shows the example part by part, if it is higher than the screen.
    ///
    /// - Parameter visit: What happens with each part while it is on the screen.
    /// - Throws: Whatever a visit throws.
    func visitParts(_ visit: () throws -> Void) rethrows {
        var end = CGFloat.infinity
        while endOfExample < end {
            end = endOfExample
            try visit()
            if end > frame.maxY { scrollOn() }
        }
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

    /// Moves the page up by two thirds of the screen, and stops there.
    private func scrollOn() {
        let lowerPoint = coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.85))
        let upperPoint = coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.18))
        lowerPoint.press(
            forDuration: 0.1,
            thenDragTo: upperPoint,
            withVelocity: .slow,
            thenHoldForDuration: 0.2
        )
    }
}
