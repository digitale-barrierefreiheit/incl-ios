/// How a group shows the possibilities from which people choose any number.
public enum DbfCheckboxGroupStyle: Equatable, Sendable {
    /// As the rows of a list.
    case list

    /// As toggle buttons in a row, for a few short possibilities.
    ///
    /// - Parameter isCheckMarkHidden: Whether the buttons show no check mark when they are on.
    case toggleButtons(isCheckMarkHidden: Bool = false)
}
