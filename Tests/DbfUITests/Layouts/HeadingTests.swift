import SwiftUI
import Testing

@testable import DbfUI

/// The size of a heading shows its place in the outline.
struct HeadingTests {
    /// Every level has its text style.
    ///
    /// Deeper levels look like the fourth.
    ///
    /// - Parameters:
    ///   - level: The place in the outline.
    ///   - style: The text style.
    @Test(arguments: [
        (AccessibilityHeadingLevel.h1, DbfTextStyle.heading1), (.h2, .heading2), (.h3, .heading3),
        (.h4, .heading4),
        (.h6, .heading4),
    ])
    func followsTheLevel(level: AccessibilityHeadingLevel, style: DbfTextStyle) {
        #expect(DbfTextStyle(of: level) == style)
    }
}
