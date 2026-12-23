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

    /// Whether the app plays sounds.
    @State private var playsSounds = false

    /// Whether the device vibrates.
    @State private var vibrates = true

    /// Whether each list has the whole screen for itself.
    @Environment(\.isExampleAlone) private var isExampleAlone

    /// All settings in one list, which scrolls by itself, or in a list for each picture.
    var body: some View {
        if isExampleAlone {
            list {
                availableSettings
                unavailableSettings
            }
            .exhibited(as: "switch-settings")
            list { unsavedSettings }.exhibited(as: "switch-not-saved")
        } else {
            list {
                availableSettings
                unavailableSettings
                unsavedSettings
            }
        }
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
        }
    }

    /// Two settings, of which the first cannot be saved.
    private var unsavedSettings: some View {
        Section {
            UnsavedSetting(value: $playsSounds, title: "Töne sind weiterhin aus.") {
                DbfSwitch("Töne", isOn: $playsSounds)
            }
            DbfSwitch("Vibration", isOn: $vibrates)
        } header: {
            heading("Nicht gespeichert")
        }
    }

    /// Puts settings into a list.
    ///
    /// - Parameter settings: The settings in their groups.
    /// - Returns: The list, and at its end the line that tells the tests where it ends.
    private func list(@ViewBuilder of settings: () -> some View) -> some View {
        List {
            settings()
            Section {
            } footer: {
                EndOfExample()
            }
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
