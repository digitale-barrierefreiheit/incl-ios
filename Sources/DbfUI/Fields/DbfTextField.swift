import SwiftUI

/// A field for one line of text.
///
/// ```swift
/// DbfTextField("E-Mail-Adresse", text: $model.email, error: model.emailError)
///     .textContentType(.emailAddress)
///     .keyboardType(.emailAddress)
/// ```
public struct DbfTextField: View {
    /// What the field asks.
    private let question: Question

    /// What people write.
    @Binding private var text: String

    /// Whether people can read the text, but not change it.
    private let isReadOnly: Bool

    /// Whether people can use the field.
    @Environment(\.isEnabled) private var isEnabled

    /// Whether people write in the field now.
    @FocusState private var isFocused: Bool

    /// Creates a field.
    ///
    /// - Parameters:
    ///   - label: What the field asks.
    ///   - text: What people write.
    ///   - hint: A sentence that helps with the answer, or says why nobody can change it now.
    ///   - error: What is wrong with the answer, without the word „Fehler:“ before it.
    ///   - isOptional: Whether people may leave the field empty.
    ///   - isReadOnly: Whether people can read the text, but not change it.
    public init(
        _ label: LocalizedStringKey,
        text: Binding<String>,
        hint: LocalizedStringKey? = nil,
        error: String? = nil,
        isOptional: Bool = false,
        isReadOnly: Bool = false
    ) {
        question = Question(label: label, hint: hint, error: error, isOptional: isOptional)
        _text = text
        self.isReadOnly = isReadOnly
    }

    /// The question, and the field below it.
    public var body: some View {
        LabeledField(question: question, focus: $isFocused) { begin in
            if isReadOnly {
                ReadOnlyText(text: text, question: question)
            } else {
                TextInput(text: $text, question: question, isFocused: $isFocused)
                    .modifier(AboveKeyboard(text: text, isWriting: isFocused))
                    .onSubmit(begin)
            }
        }
        .warnsDevelopers(
            about: Misuse.found([.unexplained: (isReadOnly || !isEnabled) && question.hint == nil])
        )
    }
}
