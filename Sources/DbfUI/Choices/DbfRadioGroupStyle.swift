/// How a group shows the possibilities from which people choose one.
public enum DbfRadioGroupStyle: Equatable, Sendable {
    /// As the rows of a list.
    case list

    /// As a segmented button, for two to four answers of one or two words.
    ///
    /// - Parameters:
    ///   - isCheckMarkHidden: Whether the chosen segment shows no check mark.
    ///   - isEqualWidth: Whether every segment is as wide as the widest.
    case segmentedButton(isCheckMarkHidden: Bool = false, isEqualWidth: Bool = false)
}
