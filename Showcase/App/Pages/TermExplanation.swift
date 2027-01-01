import DbfUI
import SwiftUI

/// The meaning of a word that not everybody knows, for those who ask.
struct TermExplanation: View {
    /// Whether the explanation is open.
    @State private var isOpen = false

    /// The button that asks, and the popover that answers.
    var body: some View {
        DbfButton("Was ist Audiodeskription?", variant: .quiet) { isOpen = true }
            .popover(isPresented: $isOpen) {
                PopoverContent(title: "Audiodeskription") {
                    Text(
                        """
                        Bei einer Audiodeskription beschreibt eine Stimme in den Sprechpausen, was im Bild \
                        zu sehen ist. Das hilft allen, die wenig oder nichts sehen.
                        """
                    )
                }
            }
    }
}
