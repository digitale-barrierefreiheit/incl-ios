import DbfUI
import SwiftUI

/// A moment of a video, with its captions as somebody has set them.
struct CaptionedVideo: View {
    /// How large captions can be.
    enum CaptionSize {
        /// As large as in most videos.
        case usual

        /// Larger, for people who do not see well.
        case large
    }

    /// How large the captions are.
    let captionSize: CaptionSize

    /// Whether the captions stand on a dark surface.
    let hasDarkSurface: Bool

    /// The title of the video, the captions below it, and how much of the video is over.
    var body: some View {
        VStack(spacing: DbfTokens.Sizes.space6) {
            Text("So entstehen gute Untertitel")
                .dbfTextStyle(.heading3)
                .foregroundStyle(.dbf(.heading))
            if hasDarkSurface {
                caption.dbfSurface(.page).environment(\.colorScheme, .dark)
            } else {
                caption
            }
        }
        .multilineTextAlignment(.center)
        .padding(.horizontal, DbfTokens.Sizes.space4)
        .padding(.vertical, DbfTokens.Sizes.space12)
        .frame(maxWidth: .infinity)
        .overlay(alignment: .bottom) { timeline }
        .dbfSurface(.emphasis)
    }

    /// What somebody says at this moment.
    private var caption: some View {
        Text("Zuerst schreibst du auf, was gesagt wird.")
            .dbfTextStyle(captionSize == .large ? .lead : .body)
            .padding(.horizontal, DbfTokens.Sizes.space2)
            .padding(.vertical, DbfTokens.Sizes.space1)
    }

    /// The line at the lower edge, whose first quarter has another color.
    private var timeline: some View {
        ZStack {
            Rectangle().fill(.dbf(.border))
            Rectangle().fill(.dbf(.ornament)).scaleEffect(x: 0.25, anchor: .leading)
        }
        .frame(height: DbfTokens.Sizes.space1)
    }
}
