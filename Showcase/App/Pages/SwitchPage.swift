import DbfUI
import SwiftUI

/// Settings in a list.
struct SwitchPage: View {
    /// Whether videos show captions.
    @State private var showsCaptions = true

    /// Whether videos show an interpreter.
    @State private var showsSignLanguage = false

    /// Whether a voice describes what happens in videos.
    @State private var playsAudioDescription = false

    /// The list of settings, which scrolls by itself.
    var body: some View {
        List {
            Section("Einstellungen für Videos") {
                DbfSwitch("Untertitel", isOn: $showsCaptions)
                DbfSwitch("Gebärdensprache", isOn: $showsSignLanguage)
                DbfSwitch(
                    "Audiodeskription",
                    isOn: $playsAudioDescription,
                    hint: "Eine Stimme beschreibt, was im Bild zu sehen ist."
                )
            }
            Section("Nicht verfügbar") {
                DbfSwitch(
                    "Audiodeskription",
                    isOn: .constant(false),
                    hint: "Für diese Videos gibt es noch keine Audiodeskription."
                )
                .disabled(true)
            }
        }
        .exhibited(as: "switch-settings")
    }
}
