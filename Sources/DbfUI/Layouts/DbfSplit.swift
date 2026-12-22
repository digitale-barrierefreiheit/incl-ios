import SwiftUI

/// Two columns in the proportion 2 : 3: a narrow one that introduces, and a wide one with the main content.
///
/// ```swift
/// DbfSplit {
///     DbfHeading("Unsere Arbeit", level: .h2)
/// } main: {
///     DbfText(markdown: "Wir schaffen Bewusstsein für digitale Barrieren.")
/// }
/// ```
///
/// Where there is little room, the columns stand below each other. VoiceOver reads the whole introduction
/// before the main content.
public struct DbfSplit<Introduction: View, Main: View>: View {
    /// What the main content is about, such as a heading.
    private let introduction: Introduction

    /// The main content.
    private let main: Main

    /// How large the person reads.
    @TextScale private var textScale: CGFloat

    /// The room between two blocks of a column.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space6

    /// Creates two columns.
    ///
    /// - Parameters:
    ///   - introduction: What the main content is about, such as a heading.
    ///   - main: The main content.
    public init(@ViewBuilder introduction: () -> Introduction, @ViewBuilder main: () -> Main) {
        self.introduction = introduction()
        self.main = main()
    }

    /// The columns.
    public var body: some View {
        SplitColumns(textScale: textScale) {
            column { introduction }
            column { main }
        }
    }

    /// Sets the blocks of a column below each other.
    ///
    /// A column is a container of its own for VoiceOver, which reads it to the end before the next one.
    ///
    /// - Parameter content: The blocks.
    /// - Returns: The column.
    private func column(@ViewBuilder content: () -> some View) -> some View {
        VStack(alignment: .leading, spacing: gap, content: content)
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityElement(children: .contain)
    }
}
