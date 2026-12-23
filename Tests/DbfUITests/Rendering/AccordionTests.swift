import SwiftUI
import Testing

@testable import DbfUI

/// An accordion shows where each of its sections begins and ends.
@MainActor
struct AccordionTests {
    /// The height of each section.
    private static let sectionHeight: CGFloat = 40

    /// The distance between two lines.
    private static let distance = sectionHeight + DbfTokens.Sizes.borderHairline

    /// Takes a picture of an accordion with two sections that draw nothing themselves.
    ///
    /// - Returns: The picture.
    /// - Throws: An error if there is no picture.
    private func pictureOfAccordion() throws -> Picture {
        let section = Color.clear.frame(height: Self.sectionHeight)
        let accordion = DbfAccordion {
            section
            section
        }
        return try #require(Picture(of: accordion.frame(width: 100)))
    }

    /// A line stands above the first section, between both and below the last one.
    ///
    /// - Parameter position: How many sections come before the line.
    /// - Throws: An error if there is no picture.
    @Test(arguments: [0, 1, 2])
    func drawsALine(behind position: Int) throws {
        let place = CGPoint(x: 50, y: CGFloat(position) * Self.distance)
        #expect(try pictureOfAccordion().isDrawn(at: place))
    }

    /// The sections themselves have no lines.
    ///
    /// - Throws: An error if there is no picture.
    @Test func leavesTheSectionsFree() throws {
        #expect(try !pictureOfAccordion().isDrawn(at: CGPoint(x: 50, y: Self.sectionHeight / 2)))
    }
}
