import SwiftUI

/// An area of an app that people reach from everywhere, through a ``DbfNavigation``.
///
/// If something waits there, the symbol shows how much:
///
/// ```swift
/// DbfDestination(
///     .messages,
///     "Nachrichten",
///     icon: .mail,
///     count: model.unread,
///     countLabel: "\(model.unread) neue"
/// )
/// ```
public struct DbfDestination<Value: Hashable> {
    /// What the app calls the area.
    let value: Value

    /// What people call the area.
    private let label: LocalizedStringKey

    /// The symbol beside the name.
    let icon: DbfIcon

    /// How much waits in the area.
    let count: AreaCount

    /// What VoiceOver says in place of the number.
    private let countLabel: LocalizedStringKey?

    /// Describes an area.
    ///
    /// - Parameters:
    ///   - value: What the app calls the area.
    ///   - label: What people call the area, in one or two words.
    ///   - icon: The symbol beside the name.
    ///   - count: How much is new or waits in the area, such as unread messages. The symbol shows it, unless
    ///     it is 0.
    ///   - countLabel: What VoiceOver says in place of the number, such as „3 neue“.
    public init(
        _ value: Value,
        _ label: LocalizedStringKey,
        icon: DbfIcon,
        count: Int = 0,
        countLabel: LocalizedStringKey? = nil
    ) {
        self.value = value
        self.label = label
        self.icon = icon
        self.count = AreaCount(number: count)
        self.countLabel = countLabel
    }

    /// Finds the name of the area as people see it.
    ///
    /// - Parameter place: Where the number stands.
    /// - Returns: The name, with the number behind it if this is its place.
    func name(withCount place: CountPlace) -> Text {
        guard place == .behindName, let words = count.words else { return Text(label) }
        return Text("\(Text(label)) (\(words))")
    }

    /// Finds the dot at the symbol of the area.
    ///
    /// - Parameter place: Where the number stands.
    /// - Returns: The number if this is its place.
    func dot(withCount place: CountPlace) -> Text? {
        place == .atSymbol ? count.words.map { Text(verbatim: $0) } : nil
    }

    /// The name of the area as people hear it, with what waits there.
    var spokenName: Text {
        guard let spokenCount else { return Text(label) }
        return Text("\(Text(label)), \(Text(spokenCount))")
    }

    /// What VoiceOver says after the name, as long as something waits.
    var spokenCount: LocalizedStringKey? {
        count.words == nil ? nil : countLabel
    }

    /// Whether people who cannot see the number hear nothing about it.
    var isCountUnexplained: Bool {
        count.words != nil && countLabel == nil
    }
}
