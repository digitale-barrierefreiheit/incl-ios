import SwiftUI

/// The ring of the logo and a sentence, in the place where something loads.
///
/// VoiceOver reads the sentence as soon as it appears, and whenever it changes. Its frame surrounds the ring,
/// too.
struct LoadingSign: View {
    /// What loads, and whether it takes longer than usual.
    let sentence: String

    /// Whether the sentence needs the room beside the ring.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// The room between the ring and the sentence beside it.
    @ScaledMetric(relativeTo: .body) private var gapBeside = DbfTokens.Sizes.space4

    /// The room between the ring and the sentence below it.
    @ScaledMetric(relativeTo: .body) private var gapBelow = DbfTokens.Sizes.space2

    /// The ring before the sentence, or above it where a line has little room.
    var body: some View {
        arrangement {
            LoadingRing(size: DbfTokens.Sizes.space1 * 10).foregroundStyle(.dbf(.selected))
            Text(verbatim: sentence).dbfTextStyle(.body).foregroundStyle(.dbf(.text))
        }
        .accessibilityElement(children: .combine)
        .takingNeededHeight()
        .dbfReadingWidth()
        .task(id: sentence) { Announcement(sentence, priority: .low).post() }
    }

    /// The arrangement of the ring and the sentence.
    private var arrangement: AnyLayout {
        isRoomScarce
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: gapBelow))
            : AnyLayout(HStackLayout(spacing: gapBeside))
    }
}
