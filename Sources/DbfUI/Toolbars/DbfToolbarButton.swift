import SwiftUI

/// A button that starts an action from a ``DbfToolbar``.
///
/// ```swift
/// DbfToolbarButton(
///     "Wiederholen",
///     icon: .redo,
///     disabledReason: model.canRedo ? nil : "Es gibt nichts zu wiederholen."
/// ) {
///     model.redo()
/// }
/// ```
///
/// What stays on, such as bold letters, is a ``DbfToggleButton``.
public struct DbfToolbarButton: View {
    /// What stands on the button.
    private let words: ChoiceWords

    /// Where the action leads.
    private let direction: DbfButtonDirection

    /// Why the button can do nothing now.
    private let disabledReason: LocalizedStringKey?

    /// What happens when somebody presses the button.
    private let action: () -> Void

    /// How the toolbar around the button looks.
    @Environment(\.toolbar) private var toolbar

    /// Whether people can use the button.
    @Environment(\.isEnabled) private var isEnabled

    /// Creates a button.
    ///
    /// - Parameters:
    ///   - title: What the button does, in one or two words. VoiceOver also reads it where people see only
    ///     the symbol.
    ///   - icon: The symbol before the words. Only that for the way on stands behind them.
    ///   - direction: Where the action leads: back, as when people undo something, or on. The button is round
    ///     at this end.
    ///   - disabledReason: Why the button can do nothing now. It then turns gray, stays in its place, and
    ///     shows this sentence in a popover when somebody presses it.
    ///   - action: What happens when somebody presses the button.
    public init(
        _ title: LocalizedStringKey,
        icon: DbfIcon? = nil,
        direction: DbfButtonDirection = .forward,
        disabledReason: LocalizedStringKey? = nil,
        action: @escaping () -> Void
    ) {
        words = ChoiceWords(title: title, icon: icon, canBeOn: false)
        self.direction = direction
        self.disabledReason = disabledReason
        self.action = action
    }

    /// The button as its toolbar wants it.
    public var body: some View {
        let shownWords = toolbar?.labels.words(of: words) ?? words
        ToolbarControl(
            words: shownWords,
            roundedEnds: direction.roundedEnds,
            isAvailable: isAvailable,
            reason: disabledReason,
            action: action
        )
        .modifier(SpokenToolbarButton(words: shownWords, isAvailable: isAvailable, hint: disabledReason))
        .warnsDevelopers(about: misuses)
    }

    /// Whether the button can do something now.
    private var isAvailable: Bool {
        isEnabled && disabledReason == nil
    }

    /// What would leave people without help.
    private var misuses: [Misuse] {
        Misuse.found([
            .unexplained: !isEnabled && disabledReason == nil,
            .toolbarButtonWithoutDirection: direction == .none,
        ])
    }
}
