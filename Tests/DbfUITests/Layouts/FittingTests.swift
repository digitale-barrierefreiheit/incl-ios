import CoreGraphics
import Testing

@testable import DbfUI

/// A row holds everything that is as wide as itself, in whichever order the widths were added.
struct FittingTests {
    /// The same widths in another order make another sum, which nobody sees.
    @Test func overlooksRoundingErrors() {
        let (sum, sameSum): (CGFloat, CGFloat) = (0.1 + 0.2 + 0.3, 0.3 + 0.2 + 0.1)
        #expect(sum > sameSum)
        #expect(sum.fits(in: sameSum))
        #expect(sameSum.fits(in: sum))
    }

    /// Not even a single pixel of the sharpest screen sticks out of a row.
    @Test func seesEveryPixel() {
        let row: CGFloat = 100
        #expect(!(row + 1 / 3).fits(in: row))
        #expect(row.fits(in: .infinity))
    }
}
