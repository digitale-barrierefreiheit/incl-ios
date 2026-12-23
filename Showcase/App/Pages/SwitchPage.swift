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
            availableSettings
            unavailableSettings
        }
        .exhibited(as: "switch-settings")
    }

    /// Settings that people can change.
    private var availableSettings: some View {
        Section {
            DbfSwitch("Untertitel", isOn: $showsCaptions)
            DbfSwitch("Gebärdensprache", isOn: $showsSignLanguage)
            DbfSwitch(
                "Audiodeskription",
                isOn: $playsAudioDescription,
                hint: "Eine Stimme beschreibt, was im Bild zu sehen ist."
            )
        } header: {
            heading("Einstellungen für Videos")
        }
    }

    /// A setting that people cannot change, with the reason.
    private var unavailableSettings: some View {
        Section {
            DbfSwitch(
                "Audiodeskription",
                isOn: .constant(false),
                hint: "Für diese Videos gibt es noch keine Audiodeskription."
            )
            .disabled(true)
        } header: {
            heading("Nicht verfügbar")
        } footer: {
            EndOfExample().padding(.top, DbfTokens.Sizes.layoutGutterNarrow)
        }
    }

    /// The heading of a group, darker than the gray of the system, which is hard to read.
    ///
    /// - Parameter title: What the settings have in common.
    /// - Returns: The heading.
    private func heading(_ title: LocalizedStringKey) -> some View {
        Text(title).dbfTextStyle(.label).foregroundStyle(.dbf(.text))
    }
}
