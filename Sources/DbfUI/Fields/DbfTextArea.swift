import SwiftUI

/// A field for several lines of text, which grows with what people write.
///
/// On a connected keyboard, the return key starts a new line, and the tab key leads to the next field.
///
/// ```swift
/// DbfTextArea("Deine Nachricht", text: $model.message, hint: "Schreib uns, worum es geht.")
/// ```
public struct DbfTextArea: View {
    /// What the text area asks.
    private let question: Question

    /// What people write.
    @Binding private var text: String

    /// Whether people can read the text, but not change it.
    private let isReadOnly: Bool

    /// How many lines are visible at least.
    private let rows: Int

    /// How many characters the text may have.
    private let limit: Int?

    /// Whether people can use the text area.
    @Environment(\.isEnabled) private var isEnabled

    /// Whether people write in the text area now.
    @FocusState private var isFocused: Bool

    /// The room between the text area and the count below it.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// Creates a text area.
    ///
    /// - Parameters:
    ///   - label: What the text area asks.
    ///   - text: What people write.
    ///   - hint: A sentence that helps with the answer, names the limit or says why nobody can change the
    ///     text now.
    ///   - error: What is wrong with the answer, without the word „Fehler:“ before it.
    ///   - isOptional: Whether people may leave the text area empty.
    ///   - isReadOnly: Whether people can read the text, but not change it.
    ///   - rows: How many lines are visible at least. The height tells people how much text you expect.
    ///   - limit: How many characters the text may have. A count below the text area says how many are left.
    ///     It cuts nothing off, so check the length when people send the form.
    public init(
        _ label: LocalizedStringKey,
        text: Binding<String>,
        hint: LocalizedStringKey? = nil,
        error: String? = nil,
        isOptional: Bool = false,
        isReadOnly: Bool = false,
        rows: Int = 5,
        limit: Int? = nil
    ) {
        question = Question(label: label, hint: hint, error: error, isOptional: isOptional)
        _text = text
        self.isReadOnly = isReadOnly
        self.rows = rows
        self.limit = limit
    }

    /// The question, the text area and the count below it.
    public var body: some View {
        LabeledField(question: question, focus: $isFocused) { _ in
            if isReadOnly {
                ReadOnlyText(text: text, question: question)
            } else {
                VStack(alignment: .leading, spacing: gap) {
                    TextInput(text: $text, question: question, rows: rows, isFocused: $isFocused)
                        .modifier(KeyboardCloser(isFocused: $isFocused))
                    if let limit { CharacterCountText(text: text, limit: limit, isFocused: isFocused) }
                }
                .modifier(AboveKeyboard(text: text, isWriting: isFocused))
            }
        }
        .warnsDevelopers(
            about: Misuse.found([
                .unexplained: (isReadOnly || !isEnabled) && question.hint == nil,
                .limitUnexplained: limit != nil && question.hint == nil,
            ])
        )
    }
}
