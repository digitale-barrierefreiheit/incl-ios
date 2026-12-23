import DbfDesign
import SwiftUI
import Testing

@testable import DbfUI

/// A page shows a whole field above the keyboard, but only if it has room for all of it.
@MainActor
@Suite(.timeLimit(.minutes(1)))
struct FieldPlaceTests {
    /// The place of the field.
    private let field = Place()

    /// A field that has stood behind the keyboard comes into view as a whole.
    ///
    /// - Parameter height: The height of the field.
    /// - Throws: An error if the test ends too early, or if the field does not appear.
    @Test(arguments: [DbfTokens.Sizes.targetIos, 200])
    func showsTheWholeField(height: CGFloat) async throws {
        let page = try await openPage(room: 500, height: height)
        #expect(try !page.shows(field))
        field.comeAboveKeyboard(isAnimated: false)
        #expect(try page.shows(field))
    }

    /// The page stays where it is if people see the whole field already.
    ///
    /// - Throws: An error if the test ends too early, or if the field does not appear.
    @Test func keepsAFieldInItsPlace() async throws {
        let page = try await openPage(room: 100, height: DbfTokens.Sizes.targetIos)
        let frame = try page.frame(of: field)
        #expect(try page.shows(field))
        field.comeAboveKeyboard(isAnimated: false)
        #expect(try page.frame(of: field) == frame)
    }

    /// The page stays where it is if the field is higher than the room above the keyboard and nobody knows in
    /// which line people write.
    ///
    /// - Throws: An error if the test ends too early, or if the field does not appear.
    @Test func leavesAHighFieldToTheSystem() async throws {
        let page = try await openPage(room: 300, height: 600)
        let frame = try page.frame(of: field)
        #expect(try !page.shows(field))
        field.comeAboveKeyboard(isAnimated: false)
        #expect(try page.frame(of: field) == frame)
    }

    /// Opens a page with a field above which there is some room, and waits until it stands still.
    ///
    /// - Parameters:
    ///   - room: The room above the field.
    ///   - height: The height of the field.
    /// - Returns: The page, the lower end of which stands behind a keyboard.
    /// - Throws: An error if the test ends too early, or if the field does not appear.
    private func openPage(room: CGFloat, height: CGFloat) async throws -> OpenPage {
        let content = ScrollView {
            VStack(spacing: 0) {
                Color.clear.frame(height: room)
                Color.clear.frame(height: height).marked(as: field)
                Color.clear.frame(height: 640)
            }
        }
        let page = OpenPage(content, keyboardHeight: 240)
        try await page.waitUntilItRests(with: field)
        return page
    }
}
