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

    /// A control that people cannot use does not answer a touch.
    ///
    /// - Parameter isOn: Whether the control is on.
    @Test(arguments: [true, false])
    func keepsUnavailableControlsStill(isOn: Bool) {
        let resting = ChoiceState(isOn: isOn, isEnabled: false)
        let touched = ChoiceState(isOn: isOn, isEnabled: false, isTouched: true)
        #expect(resting.palette == touched.palette)
        #expect(CheckboxState(isOn: isOn, isEnabled: false).palette.frame != Paint(.borderControl))
    }

    /// A check mark says that a control is on, unless a symbol stands there or the app leaves the mark out.
    @Test func showsACheckMarkWithoutASymbol() {
        #expect(ChoiceWords(title: "Liste").hasCheckMark)
        #expect(!ChoiceWords(title: "Liste", icon: .captions).hasCheckMark)
        #expect(!ChoiceWords(title: "Liste", isCheckMarkHidden: true).hasCheckMark)
    }

    /// Words disappear only if a symbol stands in for them.
    @Test func hidesWordsOnlyBesideASymbol() {
        #expect(ChoiceWords(title: "Untertitel", icon: .captions, isLabelHidden: true).isSymbolAlone)
        #expect(!ChoiceWords(title: "Untertitel", isLabelHidden: true).isSymbolAlone)
    }
}
