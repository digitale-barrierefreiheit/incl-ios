import CoreGraphics
import Testing

@testable import DbfUI

/// The frame of a field says whether people can write in it and whether its answer is wrong.
struct FieldStateTests {
    /// A wrong answer colors the frame.
    @Test func marksErrors() {
        #expect(FieldState(hasError: true).palette.frame == Paint(.error))
        #expect(FieldState().palette.frame == Paint(.borderControl))
    }

    /// The frame doubles where a click would open something.
    ///
    /// A frame that marks an error keeps its color.
    @Test func strengthensTheFrameBelowAPointer() {
        let doubled = 2 * FieldState().palette.frameWidth
        #expect(FieldState(isTouched: true).palette.frame == Paint(.text))
        #expect(FieldState(isTouched: true).palette.frameWidth == doubled)
        #expect(FieldState(hasError: true, isTouched: true).palette.frame == Paint(.error))
        #expect(FieldState(hasError: true, isTouched: true).palette.frameWidth == doubled)
    }

    /// A field that people cannot use is gray, whatever its answer, and does not react.
    ///
    /// - Parameter hasError: Whether the answer is wrong.
    @Test(arguments: [true, false])
    func staysGrayWhileUnavailable(hasError: Bool) {
        let palette = FieldState(isEnabled: false, hasError: hasError).palette
        #expect(palette.fill == Paint(.surfaceDisabled))
        #expect(palette.frame == Paint(.borderDisabled))
        #expect(FieldState(isEnabled: false, hasError: hasError, isTouched: true).palette == palette)
    }
}
