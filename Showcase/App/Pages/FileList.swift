import DbfUI
import SwiftUI

/// Files that people delete without a question, because they can take it back.
///
/// In its picture, one of them is already deleted.
struct FileList: View {
    /// What the files are called.
    private static let names = [
        "Checkliste für Kontraste", "Einladung zum Vortrag", "Anleitung für Alternativtexte",
    ]

    /// The names of the files that somebody has deleted.
    @State private var deletedNames: Set<String> = []

    /// The name of the file that somebody has deleted or taken back last.
    @State private var changedName: String?

    /// The name of the file about which VoiceOver reads.
    @AccessibilityFocusState private var readName: String?

    /// Whether the files have the whole screen for themselves.
    @Environment(\.isExampleAlone) private var isExampleAlone

    /// The text size of the device.
    @Environment(\.dynamicTypeSize) private var textSize

    /// The files below each other, with a notice in the place of each that is gone.
    var body: some View {
        VStack(alignment: .leading, spacing: DbfTokens.Sizes.space4) {
            DbfHeading("Deine Dateien", level: .h3)
            ForEach(Self.names, id: \.self) { name in
                if deletedNames.contains(name) { notice(about: name) } else { row(of: name) }
            }
        }
        .onAppear { if isExampleAlone { deletedNames = [Self.names[1]] } }
    }

    /// The name of a file with the button that deletes it.
    ///
    /// - Parameter name: The name.
    /// - Returns: Both beside each other, or below each other if the text is very large.
    private func row(of name: String) -> some View {
        let layout =
            textSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading))
            : AnyLayout(HStackLayout(alignment: .firstTextBaseline))
        return layout {
            Text(name)
                .frame(maxWidth: .infinity, alignment: .leading)
                .accessibilityFocused($readName, equals: name)
            DbfButton("Löschen", variant: .quiet) { change(name) }
                .accessibilityLabel("\(name) löschen")
        }
        .onAppear { readChange(of: name) }
    }

    /// Says that a file is gone, and leads back.
    ///
    /// - Parameter name: The name of the file.
    /// - Returns: The notice in its place.
    private func notice(about name: String) -> some View {
        DbfNotice(.success, title: "Die Datei „\(name)“ ist gelöscht.") {
            Text("Sie liegt noch 30\u{00A0}Tage im Papierkorb.")
        } actions: {
            DbfButton("Rückgängig machen", variant: .secondary) { change(name) }
        }
        .accessibilityFocused($readName, equals: name)
        .onAppear { readChange(of: name) }
    }

    /// Deletes a file, or takes that back.
    ///
    /// - Parameter name: The name of the file.
    private func change(_ name: String) {
        changedName = name
        deletedNames.formSymmetricDifference([name])
    }

    /// Lets VoiceOver read what now stands in the place of a file, because the button there is gone.
    ///
    /// - Parameter name: The name of the file.
    private func readChange(of name: String) {
        if name == changedName { readName = name }
    }
}
