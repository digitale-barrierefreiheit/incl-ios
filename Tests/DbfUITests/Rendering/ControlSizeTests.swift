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

    /// A field keeps its height when people begin to write, so that nothing below it jumps.
    ///
    /// With large text, iOS 27 itself makes an empty field up to two points lower than one with letters.
    ///
    /// - Parameter textSize: The text size.
    @Test(arguments: [DynamicTypeSize.large, .accessibility3])
    func keepsTheHeightOfAField(at textSize: DynamicTypeSize) {
        let fields = ["", "Lea"].map { DbfTextField("Name", text: .constant($0)) }
        let areas = ["", "Lea"].map { DbfTextArea("Deine Nachricht", text: .constant($0)) }
        let fieldHeights = fields.map { Measured($0, at: textSize).size.height }
        let areaHeights = areas.map { Measured($0, at: textSize).size.height }
        #expect(abs(fieldHeights[0] - fieldHeights[1]) < 2.1)
        #expect(areaHeights[0] == areaHeights[1])
    }

    /// A text area has room for as many lines as an app asks for, and grows only with the next one.
    ///
    /// - Parameters:
    ///   - rows: How many lines the app asks for.
    ///   - textSize: The text size.
    @Test(arguments: [3, 5], [DynamicTypeSize.large, .accessibility3])
    func hasRoomForItsRows(rows: Int, textSize: DynamicTypeSize) {
        let texts = [0, rows, rows + 1].map { Array(repeating: "Ja", count: $0).joined(separator: "\n") }
        let areas = texts.map { DbfTextArea("Deine Nachricht", text: .constant($0), rows: rows) }
        let heights = areas.map { Measured($0, at: textSize).size.height }
        #expect(abs(heights[0] - heights[1]) < 1)
        #expect(heights[1] < heights[2] - 10)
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

    /// Buttons in a row share it as their words need it, and not equally, so that no word breaks.
    ///
    /// With very large letters, each of them would fill a line of its own on a phone.
    @Test func leavesEachButtonItsWidth() {
        let row = DbfActions {
            DbfToggleButton("Fett", isOn: .constant(true))
            DbfToggleButton("Unterstrichen", isOn: .constant(false))
        }
        let roomy = Measured(row, within: 1000, at: .accessibility4).size
        let tight = Measured(row, within: roomy.width.rounded(.up), at: .accessibility4).size
        #expect(roomy.width < 1000)
        #expect(tight.height == roomy.height)
    }

    /// Very large words have the whole line, and the switch stands below them.
    @Test func leavesTheLineToLargeWords() {
        let words = Measured(Text("Untertitel").dbfTextStyle(.body), at: .accessibility3).size
        let row = Measured(DbfSwitch("Untertitel", isOn: .constant(true)), at: .accessibility3).size
        #expect(row.height > words.height + DbfTokens.Sizes.controlChoice)
    }

    /// Very large words have the whole line while their button is loading, and the ring stands above them.
    @Test func leavesTheLineToLoadingWords() {
        let usual = Measured(DbfButton("Antrag absenden") {}, at: .accessibility3).size
        let loading = Measured(DbfButton("Antrag absenden", isLoading: true) {}, at: .accessibility3).size
        #expect(loading.width == usual.width)
        #expect(loading.height > usual.height)
    }

    /// A symbol alone stays as wide as it is high.
    ///
    /// - Parameter textSize: The text size.
    @Test(arguments: [DynamicTypeSize.large, .accessibility5])
    func keepsSymbolsSquare(textSize: DynamicTypeSize) {
        let symbol = Measured(Control.symbolToggle.view, at: textSize).size
        #expect(abs(symbol.width - symbol.height) < 1)
    }

    /// A toggle button does not move its neighbors when it switches.
    @Test func keepsItsWidth() {
        let isOn = Measured(DbfToggleButton("Fett", isOn: .constant(true))).size
        let isOff = Measured(DbfToggleButton("Fett", isOn: .constant(false))).size
        #expect(isOn == isOff)
    }
}
