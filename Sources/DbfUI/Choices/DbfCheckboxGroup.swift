import SwiftUI

/// A question with several possibilities, from which people choose any number.
///
/// ```swift
/// DbfCheckboxGroup(
///     "Warum meldest du dich bei uns?",
///     selection: $model.reasons,
///     options: [.init(.barrier, "Ich habe eine Barriere gefunden"), .init(.somethingElse, "Etwas anderes")],
///     hint: "Wähle alles aus, was zutrifft."
/// )
/// ```
public struct DbfCheckboxGroup<Value: Hashable>: View {
    /// One of the possibilities.
    public struct Option {
        /// The possibility as all groups know it.
        let choice: Choice<Value>

        /// Creates a possibility.
        ///
        /// - Parameters:
        ///   - value: What the app gets when somebody chooses this possibility.
        ///   - label: The name of the possibility.
        ///   - icon: The symbol before the name. Only toggle buttons show it.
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

    /// What people have chosen.
    @Binding private var selection: Set<Value>

    /// The possibilities.
    private let choices: [Choice<Value>]

    /// How the group shows the possibilities.
    private let style: DbfCheckboxGroupStyle

    /// Whether people can use the group.
    @Environment(\.isEnabled) private var isEnabled

    /// Creates a group.
    ///
    /// - Parameters:
    ///   - legend: What the group asks. VoiceOver reads it before the possibilities.
    ///   - selection: What people have chosen.
    ///   - options: The possibilities.
    ///   - hint: A sentence that helps with the answer.
    ///   - error: What is wrong with the answer, without the word „Fehler:“ before it.
    ///   - isOptional: Whether people may choose nothing.
    ///   - style: How the group shows the possibilities.
    public init(
        _ legend: LocalizedStringKey,
        selection: Binding<Set<Value>>,
        options: [Option],
        hint: LocalizedStringKey? = nil,
        error: String? = nil,
        isOptional: Bool = false,
        style: DbfCheckboxGroupStyle = .list
    ) {
        question = Question(label: legend, hint: hint, error: error, isOptional: isOptional)
        _selection = selection
        choices = options.map(\.choice)
        self.style = style
    }

    /// The question, and the possibilities below it.
    public var body: some View {
        content.warnsDevelopers(about: Misuse.found([.unexplained: check.isUnexplained]))
    }

    /// The group in its style.
    @ViewBuilder private var content: some View {
        switch style {
        case .list:
            ChoiceGroup(question: question) {
                ChoiceList(choices: choices, question: question, isChosen: selection.contains) {
                    selection[contains: $0].toggle()
                }
            }
        case .toggleButtons(let isCheckMarkHidden):
            ChoiceGroup(question: question, formPart: .field) {
                ToggleButtonRow(
                    choices: choices,
                    question: question,
                    selection: $selection,
                    isCheckMarkHidden: isCheckMarkHidden
                )
            }
        }
    }

    /// Finds out whether the group would leave people without help.
    private var check: ChoiceCheck<Value> {
        ChoiceCheck(choices: choices, hint: question.hint, isEnabled: isEnabled)
    }
}
