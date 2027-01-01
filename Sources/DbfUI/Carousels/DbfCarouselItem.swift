import SwiftUI

/// A picture in a ``DbfCarousel``, as wide as its place.
///
/// ```swift
/// DbfCarouselItem(caption: "Seit 2025 gilt das Barrierefreiheitsstärkungsgesetz.") {
///     Image(.law).resizable().scaledToFit().accessibilityLabel("Ein Buch mit einem Paragrafen")
/// }
/// ```
public struct DbfCarouselItem<Picture: View>: View {
    /// What people read below the picture, as plain words in the language of the app.
    private let caption: String?

    /// The picture.
    private let picture: Picture

    /// The room between the picture and the words below it.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// The room behind the words, which keeps two captions side by side apart.
    @ScaledMetric(relativeTo: .body) private var margin = DbfTokens.Sizes.space4

    /// Creates a picture.
    ///
    /// - Parameters:
    ///   - caption: Says more than the picture shows, in at most two lines and without links. VoiceOver also
    ///     reads it after a button has brought the picture into view.
    ///   - picture: The picture with its text for VoiceOver.
    public init(caption: LocalizedStringResource? = nil, @ViewBuilder picture: () -> Picture) {
        self.caption = caption.map { String(localized: $0) }
        self.picture = picture()
    }

    /// The picture, and below it the caption.
    ///
    /// VoiceOver reads both one after the other, and not first all pictures and then all captions.
    public var body: some View {
        VStack(alignment: .leading, spacing: gap) {
            PictureFrame { picture }
            if let caption {
                Text(verbatim: caption)
                    .dbfTextStyle(.body)
                    .foregroundStyle(.dbf(.textMuted))
                    .dbfReadingWidth()
                    .padding(.trailing, margin)
            }
        }
        .takingNeededHeight()
        .accessibilityElement(children: .contain)
        .containerValue(\.caption, caption)
    }
}
