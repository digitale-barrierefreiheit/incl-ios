import DbfUI
import SwiftUI
import Testing

/// Headings show their level by their size, whatever text size people have chosen.
@MainActor
struct HeadingSizeTests {
    /// No heading is larger than one of a higher level.
    ///
    /// - Parameters:
    ///   - textSize: The text size.
    ///   - windowWidth: Whether the window is narrow or wide.
    @Test(arguments: DynamicTypeSize.allCases, [UserInterfaceSizeClass.compact, .regular])
    func ranksLevels(textSize: DynamicTypeSize, windowWidth: UserInterfaceSizeClass) {
        let heights = [AccessibilityHeadingLevel.h4, .h3, .h2, .h1].map { level in
            let heading = DbfHeading("Termine", level: level).environment(\.horizontalSizeClass, windowWidth)
            return Measured(heading, within: 1000, at: textSize).size.height
        }
        #expect(heights == heights.sorted())
    }

    /// With the largest text, a long word fits between the margins of a small iPad that is held upright.
    @Test func keepsLongWordsWhole() {
        let heading = DbfHeading("Datenschutzerklärung", level: .h1)
            .environment(\.horizontalSizeClass, .regular)
        #expect(Measured(heading, within: 2000, at: .accessibility5).size.width <= 672)
    }
}
