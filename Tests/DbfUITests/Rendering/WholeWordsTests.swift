import CoreGraphics
import DbfUI
import SwiftUI
import Testing

/// Nobody has to guess the end of a word, because no control cuts it off.
///
/// SwiftUI does so as soon as a control is narrower than its words by the smallest fraction of a point.
@MainActor
struct WholeWordsTests {
    /// Words that all need another width.
    private static let days = [
        "Montag", "Dienstag", "Mittwoch", "Donnerstag", "Freitag", "Samstag", "Sonntag",
    ]

    /// Words that move to a second line and a third one.
    private static let agreement: LocalizedStringKey =
        "Ich möchte zu Veranstaltungen eingeladen werden, bei denen es um digitale Barrierefreiheit geht."

    /// A control is as wide as its words need, with every text size.
    ///
    /// - Parameters:
    ///   - textSize: The text size.
    ///   - pixelsPerPoint: How fine the screen is.
    @Test(arguments: [DynamicTypeSize.xSmall, .xLarge, .accessibility1, .accessibility5], [2, 3])
    func givesWordsTheirRoom(textSize: DynamicTypeSize, pixelsPerPoint: CGFloat) {
        let rows = ForEach(Self.days, id: \.self) { day in
            DbfActions {
                DbfToggleButton(LocalizedStringKey(day), isOn: .constant(true))
                DbfToggleButton(LocalizedStringKey(day), isOn: .constant(false))
                DbfButton(LocalizedStringKey(day)) {}
            }
        }
        let page = VStack { rows }
            .frame(width: 2000)
            .environment(\.horizontalSizeClass, .regular)
            .dynamicTypeSize(textSize)
        #expect(SeenWords(in: page, pixelsPerPoint: pixelsPerPoint).areWhole)
    }

    /// A column may end between two pixels, for example beside another one.
    ///
    /// - Parameter pixelsPerPoint: How fine the screen is.
    @Test(arguments: [2, 3])
    func wrapsWordsInColumnsOfAnyWidth(pixelsPerPoint: CGFloat) {
        let columns = ForEach(0..<120, id: \.self) { step in
            VStack {
                DbfCheckbox(Self.agreement, isOn: .constant(true), legend: "Einladungen")
                DbfRadioGroup("Einladungen", selection: .constant(1), options: [.init(1, Self.agreement)])
                DbfButton(Self.agreement) {}
            }
            .frame(width: 200 + CGFloat(step) / 3)
        }
        #expect(SeenWords(in: VStack { columns }, pixelsPerPoint: pixelsPerPoint).areWhole)
    }
}
