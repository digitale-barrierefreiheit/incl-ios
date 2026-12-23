import XCTest

/// Takes pictures of all examples.
///
/// Those in light and in dark mode are for the manual. Those with very large text and from right to left show
/// whether the components stand that.
///
/// Each kind has a test of its own, because the system stops a test after a quarter of an hour.
@MainActor
final class ScreenshotTests: XCTestCase {
    /// Takes the pictures in light mode.
    ///
    /// - Throws: An error if a picture cannot be written, or a skip if no script has asked for pictures.
    func testTakesPicturesInLightMode() throws {
        try takePictures(of: "light")
    }

    /// Takes the pictures in dark mode.
    ///
    /// - Throws: An error if a picture cannot be written, or a skip if no script has asked for pictures.
    func testTakesPicturesInDarkMode() throws {
        XCUIDevice.shared.appearance = .dark
        defer { XCUIDevice.shared.appearance = .light }
        try takePictures(of: "dark")
    }

    /// Takes the pictures with the largest text that people can choose.
    ///
    /// - Throws: An error if a picture cannot be written, or a skip if no script has asked for pictures.
    func testTakesPicturesWithLargeText() throws {
        try takePictures(
            of: "large-text",
            with: ["-UIPreferredContentSizeCategoryName", "UICTContentSizeCategoryAccessibilityXXXL"]
        )
    }

    /// Takes the pictures from right to left, as people read Arabic and Hebrew.
    ///
    /// - Throws: An error if a picture cannot be written, or a skip if no script has asked for pictures.
    func testTakesPicturesFromRightToLeft() throws {
        try takePictures(
            of: "right-to-left",
            with: ["-AppleTextDirection", "YES", "-NSForceRightToLeftWritingDirection", "YES"]
        )
    }

    /// Writes a picture of each example into the folder that `Scripts/take-screenshots.sh` names.
    ///
    /// An example that is higher than the screen gets a picture of each further part, with its number.
    ///
    /// - Parameters:
    ///   - appearance: What the names of the pictures end with.
    ///   - settings: What is different from an ordinary device.
    /// - Throws: An error if a picture cannot be written, or a skip if no script has asked for pictures.
    private func takePictures(of appearance: String, with settings: [String] = []) throws {
        guard let path = ProcessInfo.processInfo.environment["SCREENSHOTS"] else {
            throw XCTSkip("Only Scripts/take-screenshots.sh takes pictures.")
        }
        let folder = URL(filePath: path, directoryHint: .isDirectory)
        let app = XCUIApplication.launched(at: .exhibition(), with: settings)
        try app.visitExamples { example in
            var part = 1
            try app.visitParts(ofExample: example) {
                let name = part == 1 ? example : "\(example)-\(part)"
                let picture = app.example(example).screenshot().pngRepresentation
                try picture.write(to: folder.appending(path: "\(name)_\(appearance).png"))
                part += 1
            }
        }
    }
}
