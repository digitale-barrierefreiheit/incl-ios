import CoreGraphics
import Testing

@testable import DbfUI

/// Dots stand in the middle of their line, and in several lines if one is too short for all.
struct DotRowsTests {
    /// Dots with the distance that they have at the default text size.
    private let rows = DotRows(gap: 12)

    /// All dots stand in one line if they fit.
    @Test func staysInOneLine() {
        let places = rows.places(of: 3, sized: 12, within: 60)
        #expect(places == [CGPoint(x: 0, y: 0), CGPoint(x: 24, y: 0), CGPoint(x: 48, y: 0)])
    }

    /// Dots get exactly the width that they need, and stay in one line at every text size.
    ///
    /// - Parameter count: The number of dots.
    @Test(arguments: 2...7)
    func keepsTogetherWhatFitsExactly(count: Int) {
        for thirds in 24...120 {
            let side = CGFloat(thirds) / 3
            let dots = DotRows(gap: side)
            let needed = dots.places(of: count, sized: side, within: .infinity)[count - 1].x + side
            #expect(Set(dots.places(of: count, sized: side, within: needed).map(\.y)) == [0])
        }
    }

    /// The dots of the last line stand in the middle, too.
    @Test func centersTheLastLine() {
        let places = rows.places(of: 3, sized: 12, within: 59)
        #expect(places == [CGPoint(x: 0, y: 0), CGPoint(x: 24, y: 0), CGPoint(x: 12, y: 24)])
    }

    /// A line holds at least one dot, however short it is.
    @Test func keepsOneDotInEachLine() {
        #expect(rows.places(of: 2, sized: 12, within: 5) == [.zero, CGPoint(x: 0, y: 24)])
        #expect(rows.places(of: 0, sized: 12, within: 100).isEmpty)
    }
}
