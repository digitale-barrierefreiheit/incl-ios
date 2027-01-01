import DbfUI
import SwiftUI

/// Settings for the captions of a video, which apply at once.
struct CaptionSettings: View {
    /// Whether the settings are open.
    @State private var isOpen = false

    /// How large the captions are.
    @State private var size = CaptionedVideo.CaptionSize.usual

    /// Whether the captions stand on a dark surface.
    @State private var hasDarkSurface = true

    /// The width of the video, as large as that of a popover.
    @ScaledMetric(relativeTo: .body)
    private var width = DbfTokens.Measures.setting * DbfTokens.Sizes.textSizeBody

    /// The video, and below it the button that opens the popover.
    ///
    /// The popover belongs to both, because iOS keeps free what a popover belongs to. If it belonged to the
    /// button alone, it would often open above it and cover the video.
    var body: some View {
        VStack(alignment: .leading, spacing: DbfTokens.Sizes.space4) {
            CaptionedVideo(captionSize: size, hasDarkSurface: hasDarkSurface)
            DbfButton("Untertitel einstellen", variant: .secondary) { isOpen = true }
        }
        .popover(isPresented: $isOpen) {
            PopoverContent(title: "Untertitel") { settings }
        }
        .frame(maxWidth: width)
    }

    /// The settings, whose result people see in the video.
    @ViewBuilder private var settings: some View {
        DbfSegmentedButton(
            "Größe der Untertitel",
            selection: $size,
            options: [.init(.usual, "Normal"), .init(.large, "Groß")]
        )
        DbfSwitch("Dunkle Fläche hinter den Untertiteln", isOn: $hasDarkSurface)
    }
}
