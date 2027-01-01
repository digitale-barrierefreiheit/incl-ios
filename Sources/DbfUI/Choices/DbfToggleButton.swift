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

    /// How the toolbar around the button looks, if there is one.
    @Environment(\.toolbar) private var toolbar

    /// Creates a toggle button.
    ///
    /// - Parameters:
    ///   - title: What the button turns on.
    ///   - icon: The symbol before the words. It stays when the button is on.
    ///   - isOn: Whether the button is on.
    ///   - hint: A sentence below the button, in ``DbfActions`` below the whole row. If nobody can use the
    ///     button now, it says why. In a ``DbfToolbar``, it appears only when somebody presses the gray
    ///     button.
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
        Group {
            if let toolbar {
                ToolbarToggle(
                    words: toolbar.labels.words(of: words),
                    isOn: $isOn,
                    hint: hint,
                    isHintHidden: isHintHidden
                )
            } else {
                ToggleButton(words: words, isOn: $isOn, spokenLabel: Text(words.title), hint: hint)
                    .modifier(HintBelowButton(hint: visibleHint))
            }
        }
        .warnsDevelopers(about: Misuse.found([.unexplained: !isEnabled && hint == nil]))
    }

    /// The hint, unless only VoiceOver reads it.
    private var visibleHint: ButtonHint? {
        isHintHidden ? nil : hint.map { ButtonHint(title: words.title, text: $0) }
    }
}
