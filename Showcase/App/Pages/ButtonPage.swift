import DbfUI
import SwiftUI

/// Buttons with words or symbols.
struct ButtonPage: View {
    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Varianten", name: "button-variants") { variants }
            Example("Auf dem betonten Band", name: "button-on-emphasis") { variantsOnEmphasis }
            Example("Richtung", name: "button-directions") { ButtonDirections() }
            Example("Mit Symbol", name: "button-symbols") { ButtonSymbols() }
            Example("Nicht verfügbar", name: "button-disabled") {
                DbfButton(
                    "Nachricht senden",
                    disabledReason: """
                        Gerade gibt es keine Verbindung zum Internet. Sobald sie wieder steht, kannst du die \
                        Nachricht senden.
                        """
                ) {}
            }
            Example("Ladezustand", name: "button-loading") {
                DbfButton("Antrag absenden", isLoading: true) {}
                Text("Der Antrag wird gesendet.")
            }
        }
    }

    /// A button of each variant.
    private var variants: some View {
        DbfActions {
            DbfButton("Antrag absenden") {}
            DbfButton("Entwurf speichern", variant: .secondary) {}
            DbfButton("Eingaben löschen", variant: .quiet) {}
        }
    }

    /// The same buttons on dark blue, as wide as the page.
    private var variantsOnEmphasis: some View {
        variants
            .padding(DbfTokens.Sizes.space6)
            .frame(maxWidth: .infinity, alignment: .leading)
            .dbfSurface(.emphasis)
    }
}
