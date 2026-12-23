import DbfUI
import SwiftUI

/// The controls that people hit with a finger.
enum Control: CaseIterable {
    /// A button with words.
    case button

    /// A button that looks like a link.
    case quietButton

    /// A button with a symbol alone.
    case iconButton

    /// A toggle button with words.
    case toggleButton

    /// A toggle button with a symbol alone.
    case symbolToggle

    /// A segmented button.
    case segmentedButton

    /// A setting with its switch.
    case settingSwitch

    /// A single checkbox.
    case checkbox

    /// A text field.
    case textField

    /// A dropdown.
    case dropdown

    /// A link that stands alone.
    case link

    /// The title of a disclosure.
    case disclosure

    /// The control with short words.
    @MainActor @ViewBuilder var view: some View {
        switch self {
        case .button: DbfButton("Ja") {}
        case .quietButton: DbfButton("Ja", variant: .quiet) {}
        case .iconButton: DbfIconButton(.close, label: "Schließen") {}
        case .toggleButton: DbfToggleButton("A", isOn: .constant(true))
        case .symbolToggle:
            DbfToggleButton("Untertitel", icon: .captions, isOn: .constant(true), isLabelHidden: true)
        case .segmentedButton:
            DbfSegmentedButton(
                "Größe",
                selection: .constant(1),
                options: [.init(1, "S"), .init(2, "L")],
                isLegendHidden: true
            )
        case .settingSwitch: DbfSwitch("Ton", isOn: .constant(true))
        case .checkbox: DbfCheckbox("Ja", isOn: .constant(true), legend: "Newsletter")
        case .textField: DbfTextField("Name", text: .constant(""))
        case .dropdown: DbfDropdown("Tag", selection: .constant(1), options: [.init(1, "Montag")])
        case .link: DbfLink("Satzung", destination: URL(filePath: "/satzung"))
        case .disclosure: DbfDisclosure("Ja") { EmptyView() }
        }
    }
}
