import SwiftUI

/// The button below a bar that stops what goes on.
struct CancelButton: View {
    /// What goes on.
    ///
    /// VoiceOver says it, because several of these buttons would sound alike.
    let label: LocalizedStringResource

    /// What happens when somebody presses the button.
    let action: () -> Void

    /// The button, whose word begins where the bar begins.
    var body: some View {
        ActionButton(action: action) { Text(verbatim: Words.cancel) }
            .buttonStyle(.dbfQuiet)
            .accessibilityLabel(Text("\(Text(verbatim: Words.cancel)), \(Text(label))"))
            .accessibilityInputLabels([Text(verbatim: Words.cancel)])
            .alignedByItsWord()
    }
}
