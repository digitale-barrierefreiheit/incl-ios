import SwiftUI
import Testing

@testable import DbfUI

/// A part of the library that shows words of an app and is no text with links.
struct WordPlace: Sendable, CustomTestStringConvertible {
    /// The places without a line below the words.
    static let plain = controls + texts

    /// The places with a line below the words, as below every link.
    static let underlined = [
        WordPlace("a button that looks like a link") { DbfButton($0, variant: .quiet) {} },
        WordPlace("a link") { DbfLink($0, destination: website) },
        WordPlace("a card that leads somewhere") { DbfCard($0, destination: website) { Text("Mehr") } },
    ]

    /// The labels of controls, where a finger means the control.
    private static let controls = [
        WordPlace("a filled button") { DbfButton($0) {} },
        WordPlace("a button with a frame") { DbfButton($0, variant: .secondary) {} },
        WordPlace("a toggle button") { DbfToggleButton($0, isOn: .constant(true)) },
        WordPlace("a segment") { words in
            DbfSegmentedButton("Ansicht", selection: .constant(1), options: [.init(1, words)])
        },
        WordPlace("a button in a toolbar") { words in
            DbfToolbar("Text") { DbfToolbarButton(words) {} }.frame(width: 360)
        },
        WordPlace("a checkbox") { DbfCheckbox($0, isOn: .constant(true), legend: "Antwort") },
        WordPlace("a radio button") { words in
            DbfRadioGroup("Antwort", selection: .constant(1), options: [.init(1, words)])
        },
        WordPlace("a switch") { DbfSwitch($0, isOn: .constant(true)) },
        WordPlace("a chosen answer") { ChosenAnswer(names: [Text($0)], symbol: .expand) },
        WordPlace("a disclosure") { DbfDisclosure($0) { Text("Mehr") } },
        WordPlace("the text of a card that leads somewhere") { words in
            DbfCard("Mehr", destination: website) { Text(words) }
        },
    ]

    /// Words that stand alone.
    private static let texts = [
        WordPlace("a heading") { DbfHeading($0, level: .h2) },
        WordPlace("a kicker") { DbfKicker($0) },
        WordPlace("a card") { DbfCard($0) { Text("Mehr") } },
        WordPlace("the title of a notice") { DbfNotice(.success, title: $0) { Text("Mehr") } },
        WordPlace("the word before a notice") { DbfNotice(.info, label: $0) { Text("Mehr") } },
        WordPlace("a badge") { DbfBadge($0, type: .important) },
        WordPlace("a question") { QuestionText(question: Question(label: $0)) },
        WordPlace("a question without a must") { words in
            QuestionText(question: Question(label: words, isOptional: true))
        },
        WordPlace("a hint") { HintText($0) },
        WordPlace("a reason") { ReasonPopover(reason: $0, toolbar: ToolbarStyle()) },
    ]

    /// Where the links and the cards lead.
    private static let website = URL(filePath: "/")

    /// What the test reports.
    let testDescription: String

    /// Puts words into the place.
    let view: @MainActor @Sendable (LocalizedStringKey) -> AnyView

    /// Describes a place.
    ///
    /// - Parameters:
    ///   - name: What the test reports.
    ///   - view: Puts words into the place.
    private init(_ name: String, view: @escaping @MainActor @Sendable (LocalizedStringKey) -> some View) {
        testDescription = name
        self.view = { AnyView(view($0)) }
    }
}
