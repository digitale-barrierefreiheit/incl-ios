import SwiftUI

/// Two to four short possibilities side by side, of which one is always on, such as the view of a list.
///
/// ```swift
/// DbfSegmentedButton(
///     "Termine zeigen als",
///     selection: $model.view,
///     options: [.init(.list, "Liste"), .init(.calendar, "Kalender")]
/// )
/// ```
public struct DbfSegmentedButton<Value: Hashable>: View {
    /// One of the possibilities.
    public struct Option {
        /// The possibility as all groups know it.
        let choice: Choice<Value>

        /// Creates a possibility.
        ///
        /// - Parameters:
        ///   - value: What the app gets when somebody chooses this possibility.
        ///   - label: The name of the possibility, one or two words.
        ///   - icon: The symbol before the name. Either all possibilities have one or none.
        ///   - isLabelHidden: Whether only the symbol is visible. VoiceOver reads the name all the same.
        ///   - hint: Why nobody can choose this possibility now.
        ///   - isDisabled: Whether nobody can choose this possibility now.
        public init(
            _ value: Value,
            _ label: LocalizedStringKey,
            icon: DbfIcon? = nil,
            isLabelHidden: Bool = false,
            hint: LocalizedStringKey? = nil,
            isDisabled: Bool = false
        ) {
            choice = Choice(
                value: value,
                label: label,
                icon: icon,
                isLabelHidden: isLabelHidden && icon != nil,
                hint: hint,
                isDisabled: isDisabled
            )
        }
    }

    /// What people choose, and why they cannot do so now.
    private let question: Question

    /// What people have chosen.
    @Binding private var selection: Value

    /// The possibilities.
    private let choices: [Choice<Value>]

    /// Whether only VoiceOver reads what people choose.
    private let isLegendHidden: Bool

    /// Whether the chosen segment shows no check mark.
    private let isCheckMarkHidden: Bool

    /// Whether every segment is as wide as the widest.
    private let isEqualWidth: Bool

    /// Whether people can use the segmented button.
    @Environment(\.isEnabled) private var isEnabled

    /// How the toolbar around the segmented button looks, if there is one.
    @Environment(\.toolbar) private var toolbar

    /// The room above and below the segments.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// Creates a segmented button.
    ///
    /// - Parameters:
    ///   - legend: What people choose. VoiceOver reads it before the possibilities.
    ///   - selection: What people have chosen.
    ///   - options: The possibilities.
    ///   - hint: Why nobody can choose now.
    ///   - isLegendHidden: Whether only VoiceOver reads the legend, because it is clear from what is around.
    ///   - isCheckMarkHidden: Whether the chosen segment shows no check mark.
    ///   - isEqualWidth: Whether every segment is as wide as the widest.
    public init(
        _ legend: LocalizedStringKey,
        selection: Binding<Value>,
        options: [Option],
        hint: LocalizedStringKey? = nil,
        isLegendHidden: Bool = false,
        isCheckMarkHidden: Bool = false,
        isEqualWidth: Bool = false
    ) {
        question = Question(label: legend, hint: hint)
        _selection = selection
        choices = options.map(\.choice)
        self.isLegendHidden = isLegendHidden
        self.isCheckMarkHidden = isCheckMarkHidden
        self.isEqualWidth = isEqualWidth
    }

    /// The legend, the segments and their hints.
    public var body: some View {
        VStack(alignment: .leading, spacing: gap) {
            if !isLegendHidden { QuestionText(question: Question(label: question.label)) }
            Segments(
                choices: choices,
                chosen: selection,
                question: question,
                reason: question.hint,
                isCheckMarkHidden: isCheckMarkHidden,
                isEqualWidth: isEqualWidth
            ) {
                $selection.choose($0)
            }
            HintList([question.hint] + choices.map(\.hint))
        }
        .padding(.horizontal, toolbar?.segmentMargin.width ?? 0)
        .padding(.vertical, toolbar?.segmentMargin.height ?? 0)
        .takingNeededHeight()
        .accessibilityElement(children: .contain)
        .accessibilityLabel(question.name)
        .warnsDevelopers(about: misuses)
    }

    /// What would leave people without help.
    private var misuses: [Misuse] {
        let check = ChoiceCheck(choices: choices, hint: question.hint, isEnabled: isEnabled)
        return Misuse.found([
            .unexplained: check.isUnexplained,
            .chosenSegmentDisabled: check.isOutOfReach(selection),
            .mixedIcons: check.hasMixedIcons,
        ])
    }
}
