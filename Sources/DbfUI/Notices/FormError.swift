/// An error that a check has found in a form.
struct FormError<Field: Hashable>: Identifiable {
    /// What sets an error apart from others.
    ///
    /// It is not the field itself. Otherwise, the page would take the error in the summary for the field when
    /// it looks for the place to which it has to scroll.
    struct Identity: Hashable {
        /// The field whose answer is wrong.
        let field: Field
    }

    /// The field whose answer is wrong.
    let field: Field

    /// What people have to do, without the word „Fehler:“ before it.
    let message: String

    /// The error of this field, which has a single one at most.
    var id: Identity { Identity(field: field) }
}

/// An error may move from one task to another if its field may.
extension FormError: Sendable where Field: Sendable {}
