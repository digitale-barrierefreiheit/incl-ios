import CoreGraphics
import Testing

@testable import DbfUI

/// People see whether a control is on without telling colors apart.
struct ChoiceStateTests {
    /// A control that is on is filled, one that is off is empty.
    @Test func fillsWhatIsOn() {
        #expect(ChoiceState(isOn: true).palette.fill == Paint(.selected))
        #expect(ChoiceState(isOn: false).palette.fill == .clear)
    }

    /// The frame doubles below a finger or a pointer.
    ///
    /// - Parameter isOn: Whether the control is on.
    @Test(arguments: [true, false])
    func strengthensTheFrameOfWhatIsTouched(isOn: Bool) {
        let resting = ChoiceState(isOn: isOn).palette
        let touched = ChoiceState(isOn: isOn, isTouched: true).palette
        let doubled = 2 * resting.frameWidth
        #expect(touched.frameWidth == doubled)
        #expect(touched.frame != resting.frame)
    }

    /// With more contrast, the frame hardly stands out from the fill of what is on.
    ///
    /// A second line in the color of the words shows there that the control answers. Everything else has the
    /// frame that it has otherwise.
    @Test func drawsASecondLineOnAStrongFill() {
        let touched = ChoiceState(isOn: true, isTouched: true, hasMoreContrast: true).palette
        #expect(touched.innerLine == Paint(.onSelected))
        #expect(touched.frame == Paint(.text))
        #expect(touched.frameWidth == ChoiceState(isOn: true).palette.frameWidth)
        #expect(ChoiceState(isOn: true, hasMoreContrast: true).palette == ChoiceState(isOn: true).palette)
        let empty = ChoiceState(isOn: false, isTouched: true, hasMoreContrast: true)
        #expect(empty.palette == ChoiceState(isOn: false, isTouched: true).palette)
    }

    /// A control that people cannot use does not answer a touch.
    ///
    /// - Parameters:
    ///   - isOn: Whether the control is on.
    ///   - hasMoreContrast: Whether people have asked for more contrast.
    @Test(arguments: [true, false], [true, false])
    func keepsUnavailableControlsStill(isOn: Bool, hasMoreContrast: Bool) {
        let resting = ChoiceState(isOn: isOn, isEnabled: false)
        let touched = ChoiceState(
            isOn: isOn,
            isEnabled: false,
            isTouched: true,
            hasMoreContrast: hasMoreContrast
        )
        #expect(resting.palette == touched.palette)
    }

    /// A check mark says that a control is on, unless a symbol stands there or the app leaves the mark out.
    ///
    /// Whoever has asked for more contrast sees the mark also where the app leaves it out.
    @Test func showsACheckMarkWithoutASymbol() {
        let hidden = ChoiceWords(title: "Liste", isCheckMarkHidden: true)
        #expect(ChoiceWords(title: "Liste").hasCheckMark(withMoreContrast: false))
        #expect(!hidden.hasCheckMark(withMoreContrast: false))
        #expect(hidden.hasCheckMark(withMoreContrast: true))
        for hasMoreContrast in [false, true] {
            let symbol = ChoiceWords(title: "Liste", icon: .captions)
            #expect(!symbol.hasCheckMark(withMoreContrast: hasMoreContrast))
        }
    }

    /// Words disappear only if a symbol stands in for them.
    @Test func hidesWordsOnlyBesideASymbol() {
        #expect(ChoiceWords(title: "Untertitel", icon: .captions, isLabelHidden: true).isSymbolAlone)
        #expect(!ChoiceWords(title: "Untertitel", isLabelHidden: true).isSymbolAlone)
    }
}
