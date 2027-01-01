import SwiftUI

/// An option in a list with a search, below a line that sets it apart from what stands above.
struct OptionRow<Value: Hashable>: View {
    /// The option.
    let option: DbfSelectionList<Value>.Option

    /// Whether people have chosen the option.
    let isChosen: Bool

    /// Chooses the option, or takes the choice back.
    let choose: () -> Void

    /// The line and the row, whose check mark stays near the name on a wide screen.
    var body: some View {
        VStack(spacing: 0) {
            Separator()
            ChoiceRow(
                choice: Choice(value: option.value, label: "\(option.name)"),
                isChosen: isChosen,
                spokenLabel: Text(verbatim: option.name),
                choose: choose
            )
        }
        .modifier(LineWidth(DbfTokens.Measures.setting))
    }
}
