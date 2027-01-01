import SwiftUI

/// Says beside a button in a toolbar why it can do nothing now.
struct ReasonPopover: View {
    /// The reason in one sentence.
    let reason: LocalizedStringKey

    /// How the toolbar around the button looks.
    let toolbar: ToolbarStyle

    /// Closes the popover.
    @Environment(\.dismiss) private var dismiss

    /// The sentence, in a popover that is no wider than it.
    ///
    /// Every tap closes it, also one on the sentence. On an iPhone, the system would show a sheet instead,
    /// which is too much for a single sentence.
    var body: some View {
        Button {
            dismiss()
        } label: {
            ReadingLines(width: toolbar.reasonWidth) {
                Text(reason).dbfTextStyle(.body).withoutLinks(in: .text)
            }
            .padding(toolbar.reasonMargin)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityRemoveTraits(.isButton)
        .takingNeededHeight()
        .presentationCompactAdaptation(.popover)
        .presentationBackground(.dbf(.surfaceRaised))
    }
}
