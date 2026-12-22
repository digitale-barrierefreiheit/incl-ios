import SwiftUI

/// Several sections of a page below each other, each of which opens at its title.
///
/// Use it where most people need only one or two of the sections, such as for frequent questions, and put a
/// heading above it.
///
/// ```swift
/// DbfHeading("Fragen zu barrierefreien Videos", level: .h2)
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
/// VoiceOver offers the titles as headings.
public struct DbfAccordion<Content: View>: View {
    /// The sections.
    private let content: Content

    /// Creates an accordion.
    ///
    /// - Parameter content: The sections, each one a ``DbfDisclosure``.
    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    /// The sections with a line between each two of them.
    public var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Group(subviews: content) { sections in
                ForEach(sections) { section in
                    if section.id != sections.first?.id { Separator() }
                    section
                }
            }
        }
        .environment(\.disclosurePlace, .accordion)
        .dbfReadingWidth()
    }
}
