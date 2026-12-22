import SwiftUI

/// An error in the summary.
///
/// It looks like a link in a list and leads to its field.
struct ErrorLink: View {
    /// What people have to do, in the same words as at the field.
    let message: String

    /// Leads to the field.
    let lead: () -> Void

    /// Whether the words need the room of the point before them.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// The room between the point and the words.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space3

    /// The link behind a point, as in every list.
    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: gap) {
            if !isRoomScarce { point }
            Button {
                lead()
            } label: {
                Text(verbatim: message).underline()
            }
            .buttonStyle(LinkStyle())
        }
    }

    /// The point.
    ///
    /// VoiceOver skips it.
    private var point: some View {
        Text(verbatim: "•")
            .foregroundStyle(.dbf(.ornament))
            .accessibilityHidden(true)
    }
}
