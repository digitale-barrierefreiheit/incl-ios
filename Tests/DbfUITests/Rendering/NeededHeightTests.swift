import CoreGraphics
import DbfUI
import SwiftUI
import Testing

/// A component takes the height that its words need, also where a page that does not scroll offers less.
@MainActor
struct NeededHeightTests {
    /// Words that need several lines.
    private static let words: LocalizedStringKey =
        "Ich möchte zu Veranstaltungen eingeladen werden, bei denen es um digitale Barrierefreiheit geht."

    /// Headings, texts and links keep all lines.
    @Test func keepsTheLinesOfTexts() {
        expectNeededHeight(of: DbfHeading(Self.words, level: .h2))
        expectNeededHeight(of: DbfKicker(Self.words))
        expectNeededHeight(of: DbfText(markdown: "Schreib uns, wenn du **Fragen** zu einer Barriere hast."))
        expectNeededHeight(of: DbfLink(Self.words, destination: URL(filePath: "/satzung")))
    }

    /// Controls keep all lines.
    @Test func keepsTheLinesOfControls() {
        expectNeededHeight(of: DbfButton(Self.words) {})
        expectNeededHeight(of: DbfButton("Ja", disabledReason: Self.words) {})
        expectNeededHeight(of: DbfToggleButton(Self.words, isOn: .constant(true)))
        expectNeededHeight(
            of: DbfActions { DbfToggleButton("Fett", isOn: .constant(true), hint: Self.words) }
        )
        expectNeededHeight(of: DbfSwitch(Self.words, isOn: .constant(true)))
        expectNeededHeight(
            of: DbfSegmentedButton(
                Self.words,
                selection: .constant(1),
                options: [.init(1, "Liste"), .init(2, "Kalender")]
            )
        )
    }

    /// Questions and answers keep all lines.
    @Test func keepsTheLinesOfQuestions() {
        expectNeededHeight(of: DbfTextField(Self.words, text: .constant("")))
        expectNeededHeight(of: DbfCheckbox(Self.words, isOn: .constant(true), legend: "Einladungen"))
        expectNeededHeight(
            of: DbfDropdown(Self.words, selection: .constant(1), options: [.init(1, Self.words)])
        )
        expectNeededHeight(
            of: DbfRadioGroup(Self.words, selection: .constant(1), options: [.init(1, Self.words)])
        )
        expectNeededHeight(of: DbfFormSection(Self.words) { DbfTextField("Ort", text: .constant("")) })
    }

    /// The buttons of a carousel keep all lines.
    @Test func keepsTheLinesOfCarousels() {
        let carousel = DbfCarousel(
            "Folien",
            items: [Slide(title: "Anfang"), Slide(title: "Mitte"), Slide(title: "Ende")],
            description: \.title,
            previousLabel: Self.words,
            nextLabel: Self.words,
            showsWords: true
        ) { _ in
            DbfCarouselItem { Color.blue }
        }
        expectNeededHeight(of: carousel)
    }

    /// Notices and disclosures keep all lines.
    @Test func keepsTheLinesOfContainers() {
        expectNeededHeight(of: DbfNotice(.info, title: Self.words) { Text(Self.words) })
        expectNeededHeight(
            of: DbfDisclosure(Self.words, isExpanded: .constant(true)) { Text(Self.words) }
        )
    }

    /// Offers a component much less height than it needs.
    ///
    /// - Parameters:
    ///   - component: The component.
    ///   - sourceLocation: The place in the test that names the component.
    private func expectNeededHeight(
        of component: some View,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {
        let needed = Measured(component).size.height
        let taken = Measured(component, offering: DbfTokens.Sizes.targetIos).size.height
        #expect(needed > DbfTokens.Sizes.targetIos, sourceLocation: sourceLocation)
        #expect(taken >= needed, sourceLocation: sourceLocation)
    }
}

/// A picture of a talk.
private struct Slide: Identifiable {
    /// What it is about.
    let title: String

    /// The title, which no other picture has.
    var id: String { title }
}
