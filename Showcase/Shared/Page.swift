import SwiftUI

/// A page of the catalog, named like the page of the manual about the same subject.
enum Page: String, CaseIterable, Identifiable {
    /// Buttons with words or symbols.
    case button

    /// Buttons that stay on.
    case toggleButton = "toggle-button"

    /// Buttons of which one is chosen.
    case segmentedButton = "segmented-button"

    /// Settings in a list.
    case settings = "switch"

    /// Several answers to a question, or one consent.
    case checkbox

    /// One of several answers to a question.
    case radioButton = "radio-button"

    /// One of many answers to a question.
    case dropdown

    /// A line of text.
    case textField = "text-field"

    /// A longer text.
    case textArea = "text-area"

    /// Messages of the app.
    case notice

    /// A form that has been checked.
    case errorSummary = "error-summary"

    /// Links in a text and in a list.
    case link

    /// Short texts that lead to further ones.
    case card

    /// A title that opens more information.
    case disclosure

    /// Several sections that open at their titles.
    case accordion

    /// The areas of an app.
    case navigation

    /// Parts of a page and their surfaces.
    case section

    /// Two columns.
    case split

    /// The parts of a form.
    case form

    /// Headings and what stands above them.
    case heading

    /// The colors by their purpose.
    case color

    /// The styles of texts.
    case typography

    /// The symbols by their meaning.
    case symbol

    /// The page itself, which nothing else is equal to.
    var id: Self { self }

    /// What people call the subject.
    var title: LocalizedStringKey {
        switch self {
        case .button: "Button"
        case .toggleButton: "Toggle Button"
        case .segmentedButton: "Segmented Button"
        case .settings: "Switch"
        case .checkbox: "Checkbox"
        case .radioButton: "Radio Button"
        case .dropdown: "Dropdown"
        case .textField: "Text Field"
        case .textArea: "Text Area"
        case .notice: "Notice"
        case .errorSummary: "Error Summary"
        case .link: "Link"
        case .card: "Card"
        case .disclosure: "Disclosure"
        case .accordion: "Accordion"
        case .navigation: "Navigation"
        case .section: "Abschnitte und Bänder"
        case .split: "Zwei Spalten"
        case .form: "Formular"
        case .heading: "Überschriften"
        case .color: "Farben"
        case .typography: "Typografie"
        case .symbol: "Symbole"
        }
    }
}
