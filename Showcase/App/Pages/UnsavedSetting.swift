import DbfUI
import SwiftUI

/// A setting that the app cannot save: it goes back, and a notice right below it says what holds.
struct UnsavedSetting<Value: Equatable, Control: View>: View {
    /// What the control shows.
    @Binding var value: Value

    /// What holds, although people have chosen something else.
    let title: LocalizedStringResource

    /// The control in which people change the setting.
    @ViewBuilder let control: Control

    /// What the app has saved.
    @State private var savedValue: Value?

    /// Whether the last change is lost.
    @State private var hasFailed = false

    /// Whether the setting has the whole screen for itself.
    @Environment(\.isExampleAlone) private var isExampleAlone

    /// The control with its notice.
    ///
    /// In its picture, the first attempt has already failed.
    var body: some View {
        VStack(alignment: .leading, spacing: DbfTokens.Sizes.space2) {
            control
            if hasFailed {
                DbfNotice(.error, title: title, announcement: .assertive) {
                    Text("Wir konnten die Änderung nicht speichern. Versuch es noch einmal.")
                }
            }
        }
        .onAppear { if isExampleAlone { hasFailed = true } }
        .task(id: value) { await save() }
    }

    /// Tries to save what people have chosen, and brings back what holds.
    private func save() async {
        guard let savedValue, savedValue != value else {
            self.savedValue = value
            return
        }
        hasFailed = false
        guard await Connection.hasAnswered() else { return }
        value = savedValue
        hasFailed = true
    }
}
