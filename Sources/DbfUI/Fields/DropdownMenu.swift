import SwiftUI

/// The rows in the menu of a dropdown.
///
/// The system draws them, with a check mark before the chosen one.
struct DropdownMenu<Value: Hashable>: View {
    /// What the dropdown asks.
    let question: Question

    /// The possibilities.
    let choices: [Choice<Value>]

    /// What people have chosen, if anything.
    @Binding var selection: Value?

    /// Whether the menu starts with a row that takes the choice back.
    let hasRowForNothing: Bool

    /// The rows.
    var body: some View {
        Picker(selection: $selection) {
            if hasRowForNothing { Text(verbatim: Words.pleaseChoose).tag(Value?.none) }
            ForEach(choices, id: \.value) { choice in
                Text(choice.label)
                    .tag(Value?.some(choice.value))
                    .selectionDisabled(choice.isDisabled)
            }
        } label: {
            Text(question.label)
        }
        .pickerStyle(.inline)
    }
}
