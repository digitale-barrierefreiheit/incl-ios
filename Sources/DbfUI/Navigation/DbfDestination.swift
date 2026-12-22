import SwiftUI

/// An area of an app that people reach from everywhere, through a ``DbfNavigation``.
public struct DbfDestination<Value: Hashable> {
    /// What the app calls the area.
    let value: Value

    /// What people call the area.
    let label: LocalizedStringKey

    /// The symbol beside the name.
    let icon: DbfIcon

    /// Describes an area.
    ///
    /// - Parameters:
    ///   - value: What the app calls the area.
    ///   - label: What people call the area, in one or two words.
    ///   - icon: The symbol beside the name.
    public init(_ value: Value, _ label: LocalizedStringKey, icon: DbfIcon) {
        self.value = value
        self.label = label
        self.icon = icon
    }
}
