import SwiftUI

/// Draws a toggle as the row of a list, with the switch of iOS at its end.
struct SwitchRowStyle: ToggleStyle {
    /// Draws the row.
    ///
    /// - Parameter configuration: The words of the row, and whether the setting is on.
    /// - Returns: The row.
    func makeBody(configuration: Configuration) -> some View {
        SwitchRow(configuration: configuration).toggleStyle(.switch)
    }
}

/// What people see of a setting.
private struct SwitchRow: View {
    /// The words of the row, and whether the setting is on.
    let configuration: ToggleStyleConfiguration

    /// Whether the words need the room of the switch.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// The room between the words and a switch below them.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// The switch beside the words, or below them where a line has little room, so that long words have the
    /// whole line.
    ///
    /// VoiceOver reads a single switch with all words in both cases.
    var body: some View {
        if isRoomScarce {
            VStack(alignment: .trailing, spacing: gap) {
                configuration.label.frame(maxWidth: .infinity, alignment: .leading)
                Toggle(configuration).labelsHidden()
            }
            .accessibilityRepresentation { Toggle(configuration) }
        } else {
            Toggle(configuration)
        }
    }
}
