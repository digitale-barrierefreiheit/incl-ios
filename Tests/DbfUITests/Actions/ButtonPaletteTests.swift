import CoreGraphics
import Testing

@testable import DbfUI

/// A button shows whether it is about to start its action.
struct ButtonPaletteTests {
    /// Every button changes its colors below a finger or a pointer.
    ///
    /// - Parameters:
    ///   - variant: How much weight the button has.
    ///   - hasMoreContrast: Whether people have asked for more contrast.
    @Test(arguments: DbfButtonVariant.allCases, [true, false])
    func answersATouch(variant: DbfButtonVariant, hasMoreContrast: Bool) {
        let resting = variant.palette(isTouched: false, hasMoreContrast: hasMoreContrast)
        #expect(variant.palette(isTouched: true, hasMoreContrast: hasMoreContrast) != resting)
    }

    /// With more contrast, the frame of a secondary button is strong already, so it also doubles.
    @Test func widensFramesForMoreContrast() {
        let usual = DbfTokens.Sizes.borderControl
        let secondary = DbfButtonVariant.secondary
        #expect(secondary.palette(isTouched: true, hasMoreContrast: true).frameWidth == 2 * usual)
        #expect(secondary.palette(isTouched: true, hasMoreContrast: false).frameWidth == usual)
        #expect(secondary.palette(isTouched: false, hasMoreContrast: true).frameWidth == usual)
    }
}
