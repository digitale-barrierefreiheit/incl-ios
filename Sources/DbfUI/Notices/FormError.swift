/// An error that a check has found in a form.
struct FormError<Field: Hashable>: Identifiable {
    /// The field whose answer is wrong.
    let field: Field

    /// What people have to do, without the word „Fehler:“ before it.
    let message: String

    /// The field, because each one has a single error at most.
    var id: Field { field }
}

/// An error may move from one task to another if its field may.
extension FormError: Sendable where Field: Sendable {}
