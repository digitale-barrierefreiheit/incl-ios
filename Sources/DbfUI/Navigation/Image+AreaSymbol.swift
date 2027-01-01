import SwiftUI

/// The symbols of areas in a navigation.
extension Image {
    /// Creates the symbol of an area.
    ///
    /// That of the current area is filled, because its color alone hardly tells it apart from the others.
    ///
    /// - Parameters:
    ///   - icon: What the symbol means.
    ///   - isCurrent: Whether people see this area now.
    ///   - direction: The reading direction, which some symbols follow.
    init(ofArea icon: DbfIcon, isCurrent: Bool, in direction: LayoutDirection) {
        if isCurrent, let symbol = UIImage(dbf: icon, in: direction) {
            self.init(uiImage: symbol.filled)
        } else {
            self.init(dbf: icon)
        }
    }
}
