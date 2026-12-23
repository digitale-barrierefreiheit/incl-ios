import SwiftUI

/// A button that stays on until somebody turns it off again, such as the one for captions below a video.
///
/// ```swift
/// DbfToggleButton("Untertitel", icon: .captions, isOn: $model.showsCaptions)
/// ```
public struct DbfToggleButton: View {
    /// What stands on the button.
    private let words: ChoiceWords

    /// Whether the button is on.
    @Binding private var isOn: Bool

    /// A sentence that helps with the button, or says why nobody can use it.
    private let hint: LocalizedStringKey?

    /// Whether only VoiceOver reads the hint.
    private let isHintHidden: Bool

    /// Whether people can use the button.
    @Environment(\.isEnabled) private var isEnabled

    /// The room between the button and the hint below it.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// Creates a toggle button.
    ///
    /// - Parameters:
    ///   - title: What the button turns on.
    ///   - icon: The symbol before the words. It stays when the button is on.
    ///   - isOn: Whether the button is on.
    ///   - hint: A sentence below the button. If nobody can use the button now, it says why.
    ///   - isLabelHidden: Whether only the symbol is visible. VoiceOver reads the title all the same.
    ///   - isCheckMarkHidden: Whether a button without a symbol shows no check mark when it is on.
    ///   - isHintHidden: Whether only VoiceOver reads the hint, because it is visible once for several
    ///     buttons.
    public init(
        _ title: LocalizedStringKey,
        icon: DbfIcon? = nil,
        isOn: Binding<Bool>,
        hint: LocalizedStringKey? = nil,
        isLabelHidden: Bool = false,
        isCheckMarkHidden: Bool = false,
        isHintHidden: Bool = false
    ) {
        words = ChoiceWords(
            title: title,
            icon: icon,
            isLabelHidden: isLabelHidden,
            isCheckMarkHidden: isCheckMarkHidden
        )
        _isOn = isOn
        self.hint = hint
        self.isHintHidden = isHintHidden
    }

    /// The button, and the hint below it.
    public var body: some View {
        VStack(alignment: .leading, spacing: gap) {
            ToggleButton(words: words, isOn: $isOn, spokenLabel: Text(words.title), hint: hint)
            if let hint, !isHintHidden { HintText(hint, color: .text) }
        }
        .takingNeededHeight()
        .warnsDevelopers(about: Misuse.found([.unexplained: !isEnabled && hint == nil]))
    }
}
