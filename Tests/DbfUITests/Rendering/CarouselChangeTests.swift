import SwiftUI
import Testing

@testable import DbfUI

/// People go on looking at the same picture while an app changes the ones around it.
@MainActor
@Suite(.timeLimit(.minutes(1)))
struct CarouselChangeTests {
    /// The second picture stays in front, or the third one takes its place.
    ///
    /// - Parameters:
    ///   - ids: The pictures that are there after the change.
    ///   - front: The one that people see then.
    /// - Throws: An error if the test ends too early, or if a picture does not appear.
    @Test(arguments: [([2, 3, 4, 5], 2), ([0, 1, 2, 3, 4, 5], 2), ([1, 3, 4, 5], 3)])
    func keepsThePictureInFront(ids: [Int], front: Int) async throws {
        let model = ChangingList.Model()
        let page = OpenPage(ChangingList(model: model))
        #expect(try await start(of: 2, in: model, on: page) == 0)
        model.show(ids)
        #expect(try await start(of: front, in: model, on: page) == 0)
    }

    /// Measures where a picture begins as soon as the list stands still.
    ///
    /// - Parameters:
    ///   - id: The picture.
    ///   - model: What the app shows.
    ///   - page: The page with the list.
    /// - Returns: The distance from the left edge of the window in whole points.
    /// - Throws: An error if the test ends too early, or if the picture does not appear.
    private func start(of id: Int, in model: ChangingList.Model, on page: OpenPage) async throws -> CGFloat {
        let place = try #require(model.pictures.first { $0.id == id }).place
        try await page.waitUntilItRests(with: place)
        return try page.frame(of: place).minX.rounded()
    }
}
