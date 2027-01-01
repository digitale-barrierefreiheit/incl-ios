/// How much a badge stands out.
///
/// An app shows everything that changes the plans of people in the same form.
public enum DbfBadgeType: CaseIterable, Sendable {
    /// What is good to know, such as „Ausgebucht“.
    case quiet

    /// What changes the plans of people, such as „Abgesagt“.
    ///
    /// A bar stands before the word, as at the start of a notice.
    case emphasis

    /// The same in a strong frame, for lists beside many notices or quotes, which begin with a bar, too.
    case emphasisInFrame

    /// The same as a light word on a dark label, for a screen that people look at from afar.
    ///
    /// Beside filled buttons, some people take it for one of them.
    case emphasisFilled

    /// Something has not worked, in a list that shows several states.
    case error

    /// Somebody has to take care, such as when an event takes place on another day.
    case warning

    /// Something is good to know, in a list that shows several states.
    case info

    /// Something has worked.
    case success

    /// Something that everybody should see.
    ///
    /// At most one entry of a list is that important.
    case important
}
