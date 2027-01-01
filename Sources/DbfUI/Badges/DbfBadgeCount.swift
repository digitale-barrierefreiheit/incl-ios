import SwiftUI

/// A number in a dot behind a name, for how much is new or waits for people, such as unread messages.
///
/// The number at the symbol of an area belongs to its ``DbfDestination``.
///
/// ```swift
/// HStack(alignment: .firstTextBaseline, spacing: 8) {
///     Text("Protokolle")
///     DbfBadgeCount(model.unread, countLabel: "\(model.unread) neue")
/// }
/// .accessibilityElement(children: .combine)
/// ```
public struct DbfBadgeCount: View {
    /// How much it is.
    private let number: Int

    /// What VoiceOver says in place of the number.
    private let countLabel: LocalizedStringKey

    /// How the number looks.
    private let look: CountLook

    /// How people look at the colors.
    @Environment(\.appearance) private var appearance

    /// Creates a number in a dot.
    ///
    /// - Parameters:
    ///   - count: How much it is. For 0 there is no dot.
    ///   - countLabel: What VoiceOver says in place of the number, such as „3 neue“.
    ///   - isQuiet: Whether the dot is dark blue instead of yellow, and white in dark mode, because several
    ///     entries nearly always have a number. An app shows all of its numbers in the same color.
    public init(_ count: Int, countLabel: LocalizedStringKey, isQuiet: Bool = false) {
        number = count
        self.countLabel = countLabel
        look = CountLook(isQuiet: isQuiet)
    }

    /// The number in its dot, which is a circle around a single digit.
    public var body: some View {
        if number > 0 {
            BadgeLabel(
                words: Text(number, format: .number).monospacedDigit(),
                palette: look.palette(hasMoreContrast: appearance.hasMoreContrast),
                margins: CountLook.margins
            )
            .accessibilityLabel(countLabel)
        }
    }
}
