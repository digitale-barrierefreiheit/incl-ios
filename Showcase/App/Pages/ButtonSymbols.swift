import DbfUI
import SwiftUI

/// Buttons with a symbol beside their words, and those that need no words.
struct ButtonSymbols: View {
    /// A button of the system in the look of the design system, and the three buttons with a symbol alone.
    var body: some View {
        Button {
        } label: {
            Label("Seite drucken", systemImage: "printer")
        }
        .buttonStyle(.dbfSecondary)
        HStack(spacing: DbfTokens.Sizes.space4) {
            DbfIconButton(.close, label: "Schließen") {}
            DbfIconButton(.search, label: "Suchen") {}
            DbfIconButton(.print, label: "Drucken") {}
        }
    }
}
