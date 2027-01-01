import SwiftUI

/// Popovers of the system, which open beside their button, or from the lower edge of a phone.
struct PopoverPage: View {
    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Einstellungen", name: "popover-settings") { CaptionSettings() }
            Example("Eine Erklärung", name: "popover-explanation") { TermExplanation() }
            Example("Auf dem betonten Band", name: "popover-on-emphasis") { TermExplanation().onEmphasis() }
        }
    }
}
