import SwiftUI

/// A single checkbox with which people agree to something.
///
/// ```swift
/// DbfCheckbox(
///     "Ich willige ein.",
///     isOn: $model.consent,
///     legend: "Angaben zu deiner Gesundheit",
///     isOptional: true
/// )
/// ```
public struct DbfCheckbox: View {
    /// To what people agree.
    private let label: LocalizedStringKey

    /// Whether people have agreed.
    @Binding private var isOn: Bool

    /// What the checkbox is about, with its hint and its error message.
    private let question: Question

    /// Whether people can use the checkbox.
    @Environment(\.isEnabled) private var isEnabled

    /// Creates a checkbox.
    ///
    /// - Parameters:
    ///   - label: To what people agree.
    ///   - isOn: Whether people have agreed. At first, they have not.
    ///   - legend: What the checkbox is about. VoiceOver reads it before the label.
    ///   - hint: A sentence that helps with the decision, or says why nobody can use the checkbox now.
    ///   - error: What is wrong with the answer, without the word „Fehler:“ before it.
    ///   - isOptional: Whether people may leave the checkbox empty.
    public init(
        _ label: LocalizedStringKey,
        isOn: Binding<Bool>,
        legend: LocalizedStringKey,
        hint: LocalizedStringKey? = nil,
        error: String? = nil,
        isOptional: Bool = false
    ) {
        self.label = label
        _isOn = isOn
        question = Question(label: legend, hint: hint, error: error, isOptional: isOptional)
    }

    /// The legend, and the checkbox below it.
    ///
    /// VoiceOver knows the name of the checkbox from the toggle. If it found the words inside as well, it
    /// would offer a second action with this name.
    public var body: some View {
        ChoiceGroup(question: question) {
            Toggle(isOn: $isOn) { Text(label).accessibilityHidden(true) }
                .toggleStyle(CheckboxStyle())
                .accessibilityLabel(question.spoken(Text(label)))
                .accessibilityInputLabels([label])
                .accessibilityAddTraits(.isToggle)
        }
        .warnsDevelopers(about: Misuse.found([.unexplained: !isEnabled && question.hint == nil]))
    }
}
