import SwiftUI
import Testing

@testable import DbfUI

/// The bar beside a wrong answer never covers its words.
@MainActor
struct ErrorBarTests {
    /// The width of the field, whose height is the same.
    private static let size: CGFloat = 40

    /// A place in the margin, in which the bar has to stand.
    private static let placeInTheMargin = CGPoint(x: -DbfTokens.Sizes.space2 - 2, y: size / 2)

    /// A place in the field, at which its words begin.
    private static let placeInTheField = CGPoint(x: 1, y: size / 2)

    /// Takes a picture of a field that draws nothing itself.
    ///
    /// - Parameter hasError: Whether its answer is wrong.
    /// - Returns: The picture.
    /// - Throws: An error if there is no picture.
    private func pictureOfField(hasError: Bool) throws -> Picture {
        let field = Color.clear.frame(width: Self.size, height: Self.size)
        return try #require(Picture(of: field.modifier(ErrorBar(isVisible: hasError))))
    }

    /// The bar stands in the margin before the field.
    ///
    /// - Throws: An error if there is no picture.
    @Test func standsInTheMargin() throws {
        let picture = try pictureOfField(hasError: true)
        #expect(picture.isDrawn(at: Self.placeInTheMargin))
        #expect(!picture.isDrawn(at: Self.placeInTheField))
    }

    /// A right answer has no bar.
    ///
    /// - Throws: An error if there is no picture.
    @Test func appearsOnlyWithAnError() throws {
        let picture = try pictureOfField(hasError: false)
        #expect(!picture.isDrawn(at: Self.placeInTheMargin))
    }
}
