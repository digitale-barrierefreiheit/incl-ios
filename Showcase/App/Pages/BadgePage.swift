import DbfUI
import SwiftUI

/// Words and numbers behind names.
struct BadgePage: View {
    /// Whether each example has the whole screen for itself.
    @Environment(\.isExampleAlone) private var isExampleAlone

    /// All badges in one list, which scrolls by itself, or a list for each picture.
    var body: some View {
        if isExampleAlone {
            ExampleList { events }.exhibited(as: "badge-list")
            ExampleList { types }.exhibited(as: "badge-types")
            ExampleList { squareTypes }.exhibited(as: "badge-square")
            ExampleList { counts }.exhibited(as: "badge-counts")
            Stage(name: "badge-bands") { BadgeBands() }
        } else {
            ExampleList {
                events
                types
                squareTypes
                counts
                Section { BadgeBands().listRowInsets(EdgeInsets()) }
            }
        }
    }

    /// Events, two of which are different from the others at the moment.
    private var events: some View {
        Section {
            EventRow("Kochkurs für alle", on: "Freitag, 9.\u{00A0}April") { DbfBadge("Ausgebucht") }
            EventRow("Lesekreis", on: "Montag, 12.\u{00A0}April")
            EventRow("Reparatur-Café", on: "Samstag, 17.\u{00A0}April") {
                DbfBadge("Abgesagt", type: .emphasis)
            }
        } header: {
            GroupHeading("Termine")
        }
    }

    /// Every kind of badge with round ends.
    private var types: some View {
        Section {
            BadgeTypes()
        } header: {
            GroupHeading("Rund")
        }
    }

    /// Every kind of badge with corners.
    private var squareTypes: some View {
        Section {
            BadgeTypes(isSquare: true)
        } header: {
            GroupHeading("Eckig")
        }
    }

    /// Numbers in both colors.
    @ViewBuilder private var counts: some View {
        Section {
            BadgeCounts()
        } header: {
            GroupHeading("Zahlen")
        }
        Section {
            BadgeCounts(isQuiet: true)
        } header: {
            GroupHeading("Leise Zahlen")
        }
    }
}
