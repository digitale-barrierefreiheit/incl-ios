import SwiftUI

/// A part of a page, whose blocks stand one below the other.
///
/// Room above and below sets it apart from its neighbors, without lines or boxes.
///
/// ```swift
/// ScrollView {
///     DbfSection {
///         DbfHeading("Termine", level: .h1)
///         DbfText(markdown: "Komm zu unseren Veranstaltungen.")
///     }
/// }
/// .dbfSurface(.page)
/// ```
///
/// A ``DbfBand`` sets a part of a page apart more strongly, by a surface of its own.
public struct DbfSection<Content: View>: View {
    /// The blocks.
    private let content: Content

    /// Creates a section.
    ///
    /// - Parameter content: The blocks of the section, such as a heading, texts and buttons.
    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    /// The blocks on the ground of the page.
    public var body: some View {
        SectionBlocks { content }.dbfSurface(.page)
    }
}
