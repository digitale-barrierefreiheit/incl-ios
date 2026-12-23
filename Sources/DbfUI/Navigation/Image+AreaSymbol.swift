import SwiftUI

/// The pictures of areas in a navigation.
extension Image {
    /// Creates the symbol of an area.
    ///
    /// - Parameters:
    ///   - icon: What the symbol means.
    ///   - isOnSurface: Whether the symbol is cut out of a surface.
    init(dbf icon: DbfIcon, isOnSurface: Bool) {
        if isOnSurface, let symbol = UIImage(dbf: icon) {
            self.init(uiImage: symbol.onSurface())
        } else {
            self.init(dbf: icon)
        }
    }
}
