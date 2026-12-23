import SwiftUI

/// A heading.
///
/// VoiceOver knows its level, so that people can jump from one heading to the next.
///
/// ```swift
/// DbfHeading("Termine", level: .h2)
/// ```
public struct DbfHeading: View {
    /// What the content below is about.
    private let title: LocalizedStringKey

    /// The place of the heading in the outline of the page.
    private let level: AccessibilityHeadingLevel

    /// Creates a heading.
    ///
    /// - Parameters:
    ///   - title: What the content below is about.
    ///   - level: The place of the heading in the outline of the page. A page has one heading of the first
    ///     level.
    public init(_ title: LocalizedStringKey, level: AccessibilityHeadingLevel) {
        self.title = title
        self.level = level
    }

    /// The heading in the size of its level.
    public var body: some View {
        Text(title)
            .dbfTextStyle(DbfTextStyle(of: level))
            .foregroundStyle(.dbf(.heading))
            .takingNeededHeight()
            .accessibilityAddTraits(.isHeader)
            .accessibilityHeading(level)
    }
}

/// The text styles of headings.
extension DbfTextStyle {
    /// Finds the text style of a heading.
    ///
    /// The design system knows four levels.
    ///
    /// - Parameter level: The place of the heading in the outline of the page.
    init(of level: AccessibilityHeadingLevel) {
        self =
            switch level {
            case .h1: .heading1
            case .h2: .heading2
            case .h3: .heading3
            default: .heading4
            }
    }
}
