import DbfUI
import SwiftUI

/// A recipe, and above it the buttons with which people change how its first line looks.
struct RecipeEditor: View {
    /// The form of the toolbar.
    var look = DbfToolbarLook.separate

    /// What the buttons show.
    var labels = DbfToolbarLabels.both

    /// The first line.
    @State private var line = LineOfText()

    /// What somebody has just brought back, for people who cannot see it.
    @State private var status: String?

    /// The toolbar right above the text.
    var body: some View {
        VStack(alignment: .leading, spacing: DbfTokens.Sizes.space4) {
            DbfToolbar("Zeile gestalten", look: look, labels: labels, status: $status) {
                steps
                DbfToolbarGroup {
                    DbfToggleButton("Überschrift", icon: .heading, isOn: $line.look[is: .heading])
                    boldButton
                }
                DbfToolbarGroup {
                    DbfToggleButton("Liste", icon: .list, isOn: $line.look[is: .entry])
                    DbfToggleButton("Nummerierung", icon: .listNumbered, isOn: $line.look[is: .step])
                }
            }
            RecipeTitle(look: line.look)
            Text("Für den Kuchen brauchst du 250\u{202F}g Mehl, vier Äpfel und etwas Zimt.")
        }
    }

    /// The buttons that lead to an earlier look and back.
    private var steps: some View {
        DbfToolbarGroup {
            DbfToolbarButton(
                "Rückgängig",
                icon: .undo,
                direction: .backward,
                disabledReason: line.hasEarlierLook ? nil : "Es gibt nichts rückgängig zu machen."
            ) {
                status = line.undo()
            }
            DbfToolbarButton(
                "Wiederholen",
                icon: .redo,
                disabledReason: line.hasLaterLook ? nil : "Es gibt nichts zu wiederholen."
            ) {
                status = line.redo()
            }
        }
    }

    /// The button that makes the line bold, and can do nothing for a heading.
    private var boldButton: some View {
        let isHeading = line.look[is: .heading]
        return DbfToggleButton(
            "Fett",
            icon: .bold,
            isOn: isHeading ? .constant(true) : $line.look.isBold,
            hint: isHeading ? "Überschriften sind immer fett." : nil
        )
        .disabled(isHeading)
    }
}

/// The first line of a recipe in the look that people have given it.
private struct RecipeTitle: View {
    /// How the line looks.
    let look: LineOfText.Look

    /// The line, with a sign before it if it is a part of a list.
    var body: some View {
        if look[is: .heading] {
            DbfHeading("Apfelkuchen vom Blech", level: .h3)
        } else {
            Text(verbatim: "\(sign)Apfelkuchen vom Blech").dbfTextStyle(look.isBold ? .label : .body)
        }
    }

    /// What stands before the words.
    private var sign: String {
        switch look.kind {
        case .paragraph, .heading: ""
        case .entry: "• "
        case .step: "1. "
        }
    }
}
