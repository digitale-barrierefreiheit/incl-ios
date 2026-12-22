import DbfUI
import SwiftUI
import Testing

/// Everybody hits the controls, whatever text size they have chosen.
@MainActor
struct ControlSizeTests {
    /// A finger needs 44 points, also with the smallest letters.
    ///
    /// - Parameters:
    ///   - control: The control.
    ///   - textSize: The text size.
    @Test(arguments: Control.allCases, [DynamicTypeSize.xSmall, .large])
    func isLargeEnoughForAFinger(control: Control, textSize: DynamicTypeSize) {
        let measured = Measured(control.view, at: textSize)
        #expect(measured.size.width >= DbfTokens.Sizes.targetIos)
        #expect(measured.size.height >= DbfTokens.Sizes.targetIos)
    }

    /// Letters and controls grow together, and nothing leaves a small phone.
    ///
    /// - Parameter control: The control.
    @Test(arguments: Control.allCases)
    func growsWithTheLetters(control: Control) {
        let usual = Measured(control.view).size
        let largest = Measured(control.view, at: .accessibility5).size
        #expect(largest.height > usual.height)
        #expect(largest.width <= 280)
    }

    /// Long words move to the next line instead of being cut.
    @Test func wrapsLongWords() {
        let short = Measured(DbfButton("Senden") {}).size
        let long = Measured(DbfButton("Mitgliedsantrag herunterladen und unterschreiben") {}).size
        #expect(long.height > short.height)
        #expect(long.width <= 280)
    }

    /// A short reason leaves room for another button beside its own one, and a long one runs in lines that
    /// are easy to read.
    @Test func keepsReasonsNarrow() {
        let short = Measured(DbfButton("Senden", disabledReason: "Etwas fehlt.") {}, within: 1000).size
        #expect(short.width < 300)
        let reason: LocalizedStringKey = """
            Du kannst den Antrag erst senden, wenn du alle Fragen beantwortet, die Satzung gelesen und dem \
            Beitrag zugestimmt hast.
            """
        let long = Measured(DbfButton("Senden", disabledReason: reason) {}, within: 1000).size
        #expect(long.width <= DbfTokens.Measures.reading * DbfTokens.Sizes.textSizeBody + 1)
    }

    /// A toggle button does not move its neighbors when it switches.
    @Test func keepsItsWidth() {
        let isOn = Measured(DbfToggleButton("Fett", isOn: .constant(true))).size
        let isOff = Measured(DbfToggleButton("Fett", isOn: .constant(false))).size
        #expect(isOn == isOff)
    }
}
