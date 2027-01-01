import DbfTestSupport
import SwiftUI
import Testing

@testable import DbfUI

/// People see how many segments of a ring are full.
@MainActor
struct GoalRingTests {
    /// The surfaces on which a goal may stand, in all appearances.
    nonisolated private static let grounds = Ground.all.filter { $0.surface != .emphasis }

    /// Full segments stand out from the empty ones and from the surface.
    ///
    /// - Parameter ground: The surface on which the ring stands.
    @Test(arguments: grounds)
    func setsFullSegmentsApart(ground: Ground) {
        let full = ground.color(of: GoalRing.fill(hasMoreContrast: ground.appearance.hasMoreContrast))
        #expect(Contrast(of: full, on: ground.color(of: .borderDisabled)).ratio >= 3)
        #expect(Contrast(of: full, on: ground.color(of: .background)).ratio >= 3)
    }

    /// Whoever has asked for more contrast sees the full segments in the color of texts.
    @Test func strengthensFullSegments() {
        #expect(GoalRing.fill(hasMoreContrast: false) == .selected)
        #expect(GoalRing.fill(hasMoreContrast: true) == .text)
    }

    /// A sector covers the part of a circle between its angles, clockwise from the top.
    ///
    /// - Parameters:
    ///   - point: A place in a circle with a radius of 10 points.
    ///   - isCovered: Whether the last quarter covers it.
    @Test(arguments: [
        (CGPoint(x: 5, y: 5), true), (CGPoint(x: 15, y: 5), false), (CGPoint(x: 15, y: 15), false),
        (CGPoint(x: 5, y: 15), false),
    ])
    func coversTheLastQuarter(point: CGPoint, isCovered: Bool) {
        let path = Sector(start: 270, end: 360).path(in: CGRect(x: 0, y: 0, width: 20, height: 20))
        #expect(path.contains(point) == isCovered)
    }

    /// A whole circle covers everything, and an empty sector nothing.
    @Test func coversAllOrNothing() {
        let (bounds, place) = (CGRect(x: 0, y: 0, width: 20, height: 20), CGPoint(x: 5, y: 5))
        #expect(Sector(start: 0, end: 360).path(in: bounds).contains(place))
        #expect(!Sector(start: 360, end: 360).path(in: bounds).contains(place))
    }
}
