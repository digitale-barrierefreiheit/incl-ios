import CoreGraphics
import Testing

@testable import DbfUI

/// People see what they are about to tick, and what they cannot tick now.
struct CheckboxStateTests {
    /// The frame takes a stronger color below a finger or a pointer.
    @Test func strengthensTheFrameOfWhatIsTouched() {
        #expect(CheckboxState(isOn: false, isTouched: true).palette.frame == Paint(.text))
        #expect(CheckboxState(isOn: true, isTouched: true).palette.frame == Paint(.actionHover))
    }

    /// With more contrast, the frame is strong already, so it also doubles there.
    ///
    /// - Parameter isOn: Whether the checkbox is on.
    @Test(arguments: [true, false])
    func widensFramesForMoreContrast(isOn: Bool) {
        let usual = CheckboxState(isOn: isOn).palette.frameWidth
        let touched = CheckboxState(isOn: isOn, isTouched: true, hasMoreContrast: true)
        #expect(touched.palette.frameWidth == 2 * usual)
        #expect(CheckboxState(isOn: isOn, isTouched: true).palette.frameWidth == usual)
        #expect(CheckboxState(isOn: isOn, hasMoreContrast: true).palette.frameWidth == usual)
    }

    /// A checkbox that people cannot use does not answer a touch.
    ///
    /// - Parameters:
    ///   - isOn: Whether the checkbox is on.
    ///   - hasMoreContrast: Whether people have asked for more contrast.
    @Test(arguments: [true, false], [true, false])
    func keepsUnavailableCheckboxesStill(isOn: Bool, hasMoreContrast: Bool) {
        let resting = CheckboxState(isOn: isOn, isEnabled: false)
        let touched = CheckboxState(
            isOn: isOn,
            isEnabled: false,
            isTouched: true,
            hasMoreContrast: hasMoreContrast
        )
        #expect(resting.palette == touched.palette)
        #expect(resting.words == .textDisabled)
    }
}
