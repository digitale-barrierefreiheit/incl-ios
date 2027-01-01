import SwiftUI

/// A field that opens a menu with many possibilities, from which people choose one.
///
/// ```swift
/// DbfDropdown(
///     "In welchem Bundesland wohnst du?",
///     selection: $model.federalState,
///     options: [.init(.berlin, "Berlin"), .init(.hamburg, "Hamburg")]
/// )
/// ```
public struct DbfDropdown<Value: Hashable>: View {
    /// One of the possibilities.
    public struct Option {
        /// The possibility as all groups know it.
        let choice: Choice<Value>

        /// Creates a possibility.
        ///
        /// - Parameters:
        ///   - value: What the app gets when somebody chooses this possibility.
        ///   - label: The name of the possibility.
        ///   - isDisabled: Whether nobody can choose this possibility now.
        public init(_ value: Value, _ label: LocalizedStringKey, isDisabled: Bool = false) {
            choice = Choice(value: value, label: label, isDisabled: isDisabled)
        }
    }

    /// What the dropdown asks.
    private let question: Question

    /// What people have chosen, if anything.
    @Binding private var selection: Value?

    /// The possibilities.
    private let choices: [Choice<Value>]

    /// Whether a possibility always applies, as in a setting.
    private let isSetting: Bool

    /// Whether people can use the dropdown.
    @Environment(\.isEnabled) private var isEnabled

    /// Whether a pointer rests on the dropdown.
    @State private var isUnderPointer = false

    /// Creates a dropdown.
    ///
    /// - Parameters:
    ///   - label: What the dropdown asks.
    ///   - selection: What people have chosen. At first, it is nothing, except in a setting.
    ///   - options: The possibilities.
    ///   - hint: A sentence that helps with the answer, or says why nobody can choose now.
    ///   - error: What is wrong with the answer, without the word „Fehler:“ before it.
    ///   - isOptional: Whether people may choose nothing.
    ///   - isSetting: Whether a possibility always applies. The menu then has no row for choosing nothing.
    public init(
        _ label: LocalizedStringKey,
        selection: Binding<Value?>,
        options: [Option],
        hint: LocalizedStringKey? = nil,
        error: String? = nil,
        isOptional: Bool = false,
        isSetting: Bool = false
    ) {
        question = Question(label: label, hint: hint, error: error, isOptional: isOptional && !isSetting)
        _selection = selection
        choices = options.map(\.choice)
        self.isSetting = isSetting
    }

    /// The question, and the field with the menu below it.
    public var body: some View {
        LabeledField(question: question) { begin in
            Menu {
                DropdownMenu(
                    question: question,
                    choices: choices,
                    selection: $selection.onChange(isSetting ? begin : LastAction.shared.forget),
                    hasRowForNothing: !isSetting
                )
            } label: {
                ChosenAnswer(names: [chosenName].compactMap(\.self), symbol: .expand)
                    .modifier(FieldMargins())
                    .modifier(FieldFrame(hasError: question.error != nil, isTouched: isUnderPointer))
            }
            .menuOrder(.fixed)
            .onHover { isUnderPointer = $0 }
            .accessibilityQuestion(question)
            .accessibilityValue(chosenName ?? Text(verbatim: Words.pleaseChoose))
        }
        .warnsDevelopers(about: Misuse.found([.unexplained: !isEnabled && question.hint == nil]))
    }

    /// The name of the chosen possibility.
    private var chosenName: Text? {
        choices.first { $0.value == selection }.map { Text($0.label) }
    }
}
