import SwiftUI

/// A card that leads to another place as a whole.
struct LinkCard<Content: View>: View {
    /// Where the card leads.
    let title: LocalizedStringKey

    /// The address of a website or a file.
    let destination: URL

    /// Whether people have to sign in to see where the card leads.
    let isSignInRequired: Bool

    /// One to three sentences.
    let content: Content

    /// Whether a pointer rests on the card.
    @State private var isUnderPointer = false

    /// The card.
    ///
    /// VoiceOver reads the title and the text as one link.
    var body: some View {
        Link(destination: destination) {
            CardText(content) {
                LinkWords(
                    words: Text(title),
                    notes: LinkNote.notes(on: destination, isSignInRequired: isSignInRequired)
                )
                .foregroundStyle(.dbf(isUnderPointer ? .linkHover : .link))
            }
        }
        .buttonStyle(LinkCardStyle(isUnderPointer: isUnderPointer))
        .accessibilityInputLabels([title])
        .onHover { isUnderPointer = $0 }
    }
}
