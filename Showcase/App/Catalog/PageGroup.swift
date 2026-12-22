import SwiftUI

/// Pages that belong together in the list of the catalog.
enum PageGroup: CaseIterable, Identifiable {
    /// Everything that people use or read.
    case components

    /// Everything that puts components in order.
    case layouts

    /// Everything of which components are made.
    case design

    /// The group itself, which nothing else is equal to.
    var id: Self { self }

    /// What the pages have in common.
    var title: LocalizedStringKey {
        switch self {
        case .components: "Komponenten"
        case .layouts: "Bausteine"
        case .design: "Gestaltung"
        }
    }

    /// The pages in their order.
    var pages: [Page] {
        switch self {
        case .components:
            [
                .button, .toggleButton, .segmentedButton, .settings, .checkbox, .radioButton, .dropdown,
                .textField, .textArea, .notice, .errorSummary, .link, .card, .disclosure, .accordion,
                .navigation,
            ]
        case .layouts: [.section, .split, .form, .heading]
        case .design: [.color, .typography, .symbol]
        }
    }
}
