import DbfUI
import SwiftUI

/// Several buttons that act on the content below them.
struct ToolbarPage: View {
    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Über einem Text", name: "toolbar-text") { RecipeEditor() }
            Example("In Blöcken", name: "toolbar-in-blocks") { RecipeEditor(look: .inBlocks) }
            Example("In einem Rahmen", name: "toolbar-in-frame") { RecipeEditor(look: .inFrame) }
            Example("Nur Symbole", name: "toolbar-symbols") {
                RecipeEditor(look: .inFrame, labels: .symbols)
                RecipeEditor(labels: .symbols)
                RecipeEditor(look: .inBlocks, labels: .symbols)
            }
            Example("Über einer Nachricht", name: "toolbar-message") { OpenMessage() }
            Example("Über einem Kalender", name: "toolbar-calendar") { WeekCalendar() }
        }
    }
}
