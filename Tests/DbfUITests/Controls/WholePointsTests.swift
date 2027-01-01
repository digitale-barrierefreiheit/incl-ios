import CoreGraphics
import SwiftUI
import Testing

@testable import DbfUI

/// Words always get the room that they need, and never more than there is.
struct WholePointsTests {
    /// Not even the smallest fraction of a point is missing.
    @Test func roundsTheSizeUp() {
        let size = WholePoints.size(around: CGSize(width: 304.111, height: 70.5))
        #expect(size == CGSize(width: 305, height: 71))
    }

    /// Where the size is right already, nothing changes.
    @Test func keepsWholePoints() {
        let size = CGSize(width: 304, height: 70)
        #expect(WholePoints.size(around: size) == size)
        #expect(WholePoints.room(within: ProposedViewSize(size)) == ProposedViewSize(size))
    }

    /// A view does not stick out of a column that ends between two points.
    @Test func roundsTheRoomDown() {
        let room = WholePoints.room(within: ProposedViewSize(width: 245.333, height: 99.9))
        #expect(room == ProposedViewSize(width: 245, height: 99))
    }

    /// What is left of a row may lack a rounding error, which takes no room from the words.
    @Test func overlooksRoundingErrors() {
        let left = CGFloat(266.3333333333333) - 57.333333333333336 - 8
        #expect(left < 201)
        #expect(WholePoints.room(within: ProposedViewSize(width: left, height: nil)).width == 201)
    }

    /// If nobody limits the room, it stays without a limit.
    @Test func keepsFreeRoom() {
        let room = WholePoints.room(within: ProposedViewSize(width: .infinity, height: nil))
        #expect(room == ProposedViewSize(width: .infinity, height: nil))
    }
}
