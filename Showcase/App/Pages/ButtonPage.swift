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
            Example("Nicht verfügbar", name: "button-disabled") { UnavailableButtons() }
            Example("Nicht verfügbar neben einem anderen", name: "button-disabled-in-row") {
                UnavailableButtons(isInRow: true)
            }
            Example("Nicht verfügbar auf dem betonten Band", name: "button-disabled-on-emphasis") {
                unavailableVariantsOnEmphasis
            }
            Example("Ladezustand", name: "button-loading", timeToRest: .seconds(6)) {
                DbfButton("Antrag absenden", isLoading: true) {}
                SendingStatus()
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

    /// The same buttons on dark blue.
    private var variantsOnEmphasis: some View {
        variants.onEmphasis()
    }

    /// A button of each variant that nobody can use, all for the same reason, on dark blue.
    private var unavailableVariantsOnEmphasis: some View {
        DbfActions {
            DbfButton("Nachricht senden", disabledReason: "Gerade gibt es keine Verbindung.") {}
            DbfButton(
                "Entwurf speichern",
                variant: .secondary,
                disabledReason: "Gerade gibt es keine Verbindung."
            ) {}
            DbfButton(
                "Anhang entfernen",
                variant: .quiet,
                disabledReason: "Gerade gibt es keine Verbindung."
            ) {}
        }
        .onEmphasis()
    }
}
