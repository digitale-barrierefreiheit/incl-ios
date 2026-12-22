import DbfUI
import SwiftUI

/// The toggle buttons below a video.
struct VideoOptions: View {
    /// Whether the video shows captions.
    @State private var showsCaptions = true

    /// Whether a voice describes what happens in the video.
    @State private var playsAudioDescription = false

    /// The buttons.
    var body: some View {
        DbfActions {
            DbfToggleButton("Untertitel", icon: .captions, isOn: $showsCaptions)
            DbfToggleButton("Audiodeskription", icon: .audioDescription, isOn: $playsAudioDescription)
        }
    }
}
