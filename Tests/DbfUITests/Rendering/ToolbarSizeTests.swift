import SwiftUI
import Testing

@testable import DbfUI

/// A toolbar keeps together what belongs together, and everybody hits its buttons.
@MainActor
struct ToolbarSizeTests {
    /// A finger needs 44 points, in a block between the lines.
    ///
    /// - Parameters:
    ///   - look: The form of the toolbar.
    ///   - textSize: The text size that people have chosen.
    @Test(arguments: DbfToolbarLook.allCases, [DynamicTypeSize.xSmall, .large])
    func isLargeEnoughForAFinger(look: DbfToolbarLook, textSize: DynamicTypeSize) {
        let group = DbfToolbarGroup { DbfToolbarButton("Fett", icon: .bold) {} }
            .environment(\.toolbar, ToolbarStyle(look: look, labels: .symbols))
        let size = Measured(group, at: textSize).size
        let least = ToolbarStyle(look: look).smallestSize
        #expect(size.width >= least.width)
        #expect(size.height >= least.height)
    }

    /// Groups stand side by side as long as they fit, and then below each other.
    @Test func movesWholeGroups() {
        let toolbar = DbfToolbar("Aktionen für die Nachricht") {
            DbfToolbarGroup {
                DbfToolbarButton("A") {}
                DbfToolbarButton("B") {}
            }
            DbfToolbarGroup { DbfToolbarButton("C") {} }
        }
        #expect(abs(Measured(toolbar, within: 1_000).size.height - 72) < 1)
        #expect(abs(Measured(toolbar, within: 180).size.height - 132) < 1)
    }

    /// Long words stay whole on a small phone, also with large text.
    ///
    /// - Parameter look: The form of the toolbar.
    @Test(arguments: DbfToolbarLook.allCases)
    func keepsWordsWhole(look: DbfToolbarLook) {
        let toolbar = DbfToolbar("Text gestalten", look: look) {
            DbfToolbarGroup {
                DbfToggleButton("Nummerierung", icon: .listNumbered, isOn: .constant(true))
            }
        }
        .environment(\.horizontalSizeClass, .compact)
        let oneLine = Measured(toolbar, within: 1_000, at: .accessibility3).size.height
        #expect(Measured(toolbar, within: 335, at: .accessibility3).size.height == oneLine)
    }
}
