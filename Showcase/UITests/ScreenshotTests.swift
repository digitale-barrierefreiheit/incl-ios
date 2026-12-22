import XCTest

/// Takes the pictures of all examples for the manual, in light and in dark mode.
@MainActor
final class ScreenshotTests: XCTestCase {
    /// The modes and what the names of their pictures end with.
    private static let modes: [(appearance: XCUIDevice.Appearance, name: String)] = [
        (.dark, "dark"), (.light, "light"),
    ]

    /// Writes the pictures into the folder that `Scripts/take-screenshots.sh` names.
    ///
    /// Each mode is set before the showcase starts, so that no picture shows a change from one to the
    /// other. The light one comes last, and the device keeps it.
    ///
    /// - Throws: An error if a picture cannot be written, or a skip if no script has asked for pictures.
    func testTakesPictures() throws {
        guard let path = ProcessInfo.processInfo.environment["SCREENSHOTS"] else {
            throw XCTSkip("Only Scripts/take-screenshots.sh takes pictures.")
        }
        let folder = URL(filePath: path, directoryHint: .isDirectory)
        let exhibits = Exhibit.all()
        for mode in Self.modes {
            XCUIDevice.shared.appearance = mode.appearance
            for exhibit in exhibits {
                let picture = exhibit.launched().example(exhibit.name).screenshot().pngRepresentation
                try picture.write(to: folder.appending(path: "\(exhibit.name)_\(mode.name).png"))
            }
        }
    }
}
