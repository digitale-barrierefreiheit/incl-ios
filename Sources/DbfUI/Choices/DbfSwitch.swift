import SwiftUI

/// A setting that is on or off, as the row of a list.
///
/// It applies at once. A heading above it needs our text style and color, because the gray of iOS is hard
/// to read.
///
/// ```swift
/// Section {
///     DbfSwitch("Untertitel", isOn: $model.showsCaptions)
/// } header: {
///     Text("Einstellungen für Videos").dbfTextStyle(.label).foregroundStyle(.dbf(.text))
/// }
/// ```
///
/// If the app cannot save the setting, it turns the switch back and says so in the same row:
///
/// ```swift
/// VStack(alignment: .leading, spacing: DbfTokens.Sizes.space2) {
///     DbfSwitch("Untertitel", isOn: $model.showsCaptions)
///     if model.hasFailed {
///         DbfNotice(.error, title: "Untertitel sind weiterhin aus.", announcement: .assertive) {
///             Text("Wir konnten die Änderung nicht speichern. Versuch es noch einmal.")
///         }
///     }
/// }
/// ```
///
/// Outside of lists, a ``DbfToggleButton`` turns something on, and a ``DbfCheckbox`` asks people to agree.
public struct DbfSwitch: View {
    /// What the switch turns on.
    private let label: LocalizedStringKey

    /// Whether the switch is on.
    @Binding private var isOn: Bool

    /// A sentence that helps with the switch, or says why nobody can use it.
    private let hint: LocalizedStringKey?

    /// Whether people can use the switch.
    @Environment(\.isEnabled) private var isEnabled

    /// How people look at the colors.
    @Environment(\.appearance) private var appearance

    /// The room between the label and the hint.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space1

    /// Creates a switch.
    ///
    /// - Parameters:
    ///   - label: What the switch turns on.
    ///   - isOn: Whether the switch is on.
    ///   - hint: A sentence below the label. If nobody can use the switch now, it says why.
    public init(_ label: LocalizedStringKey, isOn: Binding<Bool>, hint: LocalizedStringKey? = nil) {
        self.label = label
        _isOn = isOn
        self.hint = hint
    }

    /// The label with its hint, and the switch of iOS.
    public var body: some View {
        ActionStart { begin in
            Toggle(isOn: $isOn.onChange { _ = begin() }) {
                VStack(alignment: .leading, spacing: gap) {
                    Text(label)
                        .dbfTextStyle(.body)
                        .withoutLinks(in: isEnabled ? .text : .textDisabled)
                    if let hint { HintText(hint) }
                }
            }
        }
        .toggleStyle(SwitchRowStyle())
        .tint(trackColor)
        .accessibilityInputLabels([label])
        .frame(minHeight: DbfTokens.Sizes.targetIos)
        .takingNeededHeight()
        .warnsDevelopers(about: Misuse.found([.unexplained: !isEnabled && hint == nil]))
    }

    /// The color of the track while the switch is on.
    ///
    /// The knob of iOS is white in both modes, so the track is dark enough for it in both.
    private var trackColor: Color {
        appearance.isDark ? DbfTokens.Colors.blue500 : DbfColorRole.selected.color(on: .page, in: appearance)
    }
}
