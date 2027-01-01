import SwiftUI

/// A question with more than about 15 answers that people know by name, such as languages or countries.
///
/// The form shows what people have chosen. A page of its own lists all options below a search. Every choice
/// counts at once.
///
/// ```swift
/// DbfSelectionList(
///     "Welche Sprachen kannst du?",
///     selection: $model.languages,
///     options: allLanguages,
///     searchLabel: "Sprache suchen",
///     count: { $0 == 1 ? "1 Sprache" : "\($0) Sprachen" }
/// )
/// ```
///
/// The form has to stand in a `NavigationStack`.
public struct DbfSelectionList<Value: Hashable>: View {
    /// What the list asks.
    private let question: Question

    /// What people have chosen.
    @Binding private var selection: Set<Value>

    /// Whether people can choose only one option.
    private let isSingle: Bool

    /// The options.
    private let options: [Option]

    /// What the search is called.
    private let searchLabel: LocalizedStringKey

    /// Counts the options.
    private let count: OptionCount

    /// Whether the app lets people choose something.
    @Environment(\.isEnabled) private var isEnabled

    /// Creates a list from which people choose several options.
    ///
    /// - Parameters:
    ///   - legend: What the list asks.
    ///   - selection: What people have chosen.
    ///   - options: The options, each of them once, in the order of the alphabet unless another one is usual.
    ///     Leave out what nobody can choose now.
    ///   - searchLabel: What the search is called, such as „Sprache suchen“.
    ///   - count: Names a number of options, such as „1 Sprache“ and „29 Sprachen“.
    ///   - hint: A sentence that helps with the answer.
    ///   - error: What is wrong with the answer, without the word „Fehler:“ before it.
    ///   - isOptional: Whether people may choose nothing.
    public init(
        _ legend: LocalizedStringKey,
        selection: Binding<Set<Value>>,
        options: [Option],
        searchLabel: LocalizedStringKey,
        count: @escaping (Int) -> LocalizedStringResource,
        hint: LocalizedStringKey? = nil,
        error: String? = nil,
        isOptional: Bool = false
    ) {
        question = Question(label: legend, hint: hint, error: error, isOptional: isOptional)
        _selection = selection
        isSingle = false
        self.options = options
        self.searchLabel = searchLabel
        self.count = OptionCount(name: count)
    }

    /// Creates a list from which people choose one option.
    ///
    /// - Parameters:
    ///   - legend: What the list asks.
    ///   - selection: What people have chosen. At first, it is nothing.
    ///   - options: The options, each of them once, in the order of the alphabet unless another one is usual.
    ///     Leave out what nobody can choose now.
    ///   - searchLabel: What the search is called, such as „Sprache suchen“.
    ///   - count: Names a number of options, such as „1 Sprache“ and „29 Sprachen“.
    ///   - hint: A sentence that helps with the answer.
    ///   - error: What is wrong with the answer, without the word „Fehler:“ before it.
    ///   - isOptional: Whether people may choose nothing.
    public init(
        _ legend: LocalizedStringKey,
        selection: Binding<Value?>,
        options: [Option],
        searchLabel: LocalizedStringKey,
        count: @escaping (Int) -> LocalizedStringResource,
        hint: LocalizedStringKey? = nil,
        error: String? = nil,
        isOptional: Bool = false
    ) {
        question = Question(label: legend, hint: hint, error: error, isOptional: isOptional)
        _selection = selection.asSet
        isSingle = true
        self.options = options
        self.searchLabel = searchLabel
        self.count = OptionCount(name: count)
    }

    /// The question, and a field with the answer that leads to the page with the options.
    public var body: some View {
        LabeledField(question: question) { _ in
            NavigationLink {
                SelectionPage(
                    question: question,
                    options: options,
                    selection: $selection.onChange(LastAction.shared.forget),
                    isSingle: isSingle,
                    searchLabel: searchLabel,
                    count: count
                )
            } label: {
                ChosenAnswer(names: chosenNames.map { Text(verbatim: $0) }, symbol: .forward)
            }
            .buttonStyle(FieldLinkStyle(hasError: question.error != nil, isAvailable: isEnabled))
            .accessibilityQuestion(question)
            .accessibilityValue(spokenAnswer)
        }
    }

    /// The names of the chosen options, in the order of the list.
    private var chosenNames: [String] {
        options.filter { selection.contains($0.value) }.map(\.name)
    }

    /// The answer as VoiceOver reads it.
    private var spokenAnswer: String {
        chosenNames.isEmpty ? Words.pleaseChoose : chosenNames.joined(separator: ", ")
    }
}
