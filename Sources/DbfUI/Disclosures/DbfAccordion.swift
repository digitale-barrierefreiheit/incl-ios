import SwiftUI

/// Several sections of a page below each other, each of which opens at its title.
///
/// Use it where most people need only one or two of the sections, such as for frequent questions, and put a
/// heading above it.
///
/// ```swift
/// DbfHeading("Fragen zu Videos", level: .h2)
/// DbfAccordion {
///     DbfDisclosure("Wem helfen Untertitel?") {
///         Text("Menschen, die gehörlos oder schwerhörig sind.")
///     }
///     DbfDisclosure("Was ist eine Audiodeskription?") {
///         Text("Eine Stimme beschreibt, was im Bild zu sehen ist.")
///     }
/// }
/// ```
///
/// Whoever opens a section closes the former one, so that the page stays short. The title stays where people
/// have tapped it, even if a section above it closes. VoiceOver offers the titles as headings.
public struct DbfAccordion<Content: View>: View {
    /// Whether several sections may be open at the same time.
    private let allowsMultiple: Bool

    /// The sections.
    private let content: Content

    /// The only section that is open.
    @State private var openSection = OpenSection()

    /// Creates an accordion.
    ///
    /// - Parameters:
    ///   - allowsMultiple: Whether several sections may be open at the same time. This helps where people
    ///     compare them, or where many need more than one.
    ///   - content: The sections, each one a ``DbfDisclosure``.
    public init(allowsMultiple: Bool = false, @ViewBuilder content: () -> Content) {
        self.allowsMultiple = allowsMultiple
        self.content = content()
    }

    /// The sections between lines.
    public var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            AccordionLine()
            ForEach(subviews: content) { section in
                section
                AccordionLine()
            }
        }
        .environment(\.disclosurePlace, .accordion)
        .environment(\.openSection, allowsMultiple ? nil : $openSection)
        .modifier(TitleHold(openSection: openSection))
        .dbfReadingWidth()
    }
}
