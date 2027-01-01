import SwiftUI

/// A question with several possibilities, from which people choose one.
///
/// ```swift
/// DbfRadioGroup(
///     "Wie nimmst du an der Mitgliederversammlung teil?",
///     selection: $model.participation,
///     options: [.init(.onSite, "Vor Ort"), .init(.video, "Per Videotelefonie")]
/// )
/// ```
public struct DbfRadioGroup<Value: Hashable>: View {
    /// One of the possibilities.
    public struct Option {
        /// The possibility as all groups know it.
        let choice: Choice<Value>

        /// Creates a possibility.
        ///
        /// - Parameters:
        ///   - value: What the app gets when somebody chooses this possibility.
        ///   - label: The name of the possibility.
        ///   - icon: The symbol before the name. Only a segmented button shows it.
        ///   - hint: A sentence that helps with this possibility, or says why nobody can choose it now.
        ///   - isDisabled: Whether nobody can choose this possibility now.
        public init(
            _ value: Value,
            _ label: LocalizedStringKey,
            icon: DbfIcon? = nil,
            hint: LocalizedStringKey? = nil,
            isDisabled: Bool = false
        ) {
            choice = Choice(value: value, label: label, icon: icon, hint: hint, isDisabled: isDisabled)
        }
    }

    /// What the group asks.
    private let question: Question

    /// What people have chosen, if anything.
    @Binding private var selection: Value?

    /// The possibilities.
    private let choices: [Choice<Value>]

    /// How the group shows the possibilities.
    private let style: DbfRadioGroupStyle

    /// Whether people can use the group.
    @Environment(\.isEnabled) private var isEnabled

    /// Creates a group.
    ///
    /// - Parameters:
    ///   - legend: What the group asks. VoiceOver reads it before the possibilities.
    ///   - selection: What people have chosen. At first, it is nothing.
    ///   - options: The possibilities.
    ///   - hint: A sentence that helps with the answer.
    ///   - error: What is wrong with the answer, without the word „Fehler:“ before it.
    ///   - isOptional: Whether people may choose nothing.
    ///   - style: How the group shows the possibilities.
    public init(
        _ legend: LocalizedStringKey,
        selection: Binding<Value?>,
        options: [Option],
        hint: LocalizedStringKey? = nil,
        error: String? = nil,
        isOptional: Bool = false,
        style: DbfRadioGroupStyle = .list
    ) {
        question = Question(label: legend, hint: hint, error: error, isOptional: isOptional)
        _selection = selection
        choices = options.map(\.choice)
        self.style = style
    }

    /// The question, and the possibilities below it.
    public var body: some View {
        content.warnsDevelopers(about: misuses)
    }

    /// The group in its style.
    @ViewBuilder private var content: some View {
        switch style {
        case .list:
            ChoiceGroup(question: question) {
                ChoiceList(
                    choices: choices,
                    question: question,
                    isChosen: { $0 == selection },
                    choose: { $selection.choose($0) }
                )
            }
        case .segmentedButton(let isCheckMarkHidden, let isEqualWidth):
            ChoiceGroup(question: question, formPart: .field) {
                Segments(
                    choices: choices,
                    chosen: selection,
                    question: question,
                    isCheckMarkHidden: isCheckMarkHidden,
                    isEqualWidth: isEqualWidth
                ) {
                    $selection.choose($0)
                }
                HintList(choices.map(\.hint))
            }
        }
    }

    /// What would leave people without help.
    private var misuses: [Misuse] {
        let check = ChoiceCheck(choices: choices, hint: question.hint, isEnabled: isEnabled)
        return Misuse.found([
            .unexplained: check.isUnexplained,
            .mixedIcons: style != .list && check.hasMixedIcons,
        ])
    }
}
