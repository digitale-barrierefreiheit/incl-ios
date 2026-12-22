import SwiftUI

/// A button that shows only a symbol.
///
/// Every other action is a ``DbfButton`` with words.
///
/// ```swift
/// DbfIconButton(.close, label: "Schließen") { dismiss() }
/// ```
public struct DbfIconButton: View {
    /// What the button shows.
    private let symbol: DbfIconButtonSymbol

    /// What the button does.
    private let label: LocalizedStringKey

    /// What happens when somebody presses the button.
    private let action: () -> Void

    /// Creates a button.
    ///
    /// - Parameters:
    ///   - symbol: What the button shows.
    ///   - label: What the button does. VoiceOver reads it, and a pointer above the button shows it where the
    ///     system knows help tags.
    ///   - action: What happens when somebody presses the button.
    public init(_ symbol: DbfIconButtonSymbol, label: LocalizedStringKey, action: @escaping () -> Void) {
        self.symbol = symbol
        self.label = label
        self.action = action
    }

    /// The symbol on a surface that is large enough for every finger.
    public var body: some View {
        Button {
            action()
        } label: {
            Label {
                Text(label)
            } icon: {
                DbfSymbol(symbol.icon)
            }
            .labelStyle(.iconOnly)
        }
        .buttonStyle(.dbfQuiet)
        .accessibilityLabel(label)
        .help(label)
        .accessibilityHint(ifPresent: nil)
    }
}
