import SwiftUI

/// The pictures of symbols.
extension Image {
    /// Creates the picture of a symbol, from the system or from the design system.
    ///
    /// - Parameter icon: What the symbol means.
    package init(dbf icon: DbfIcon) {
        if let systemName = icon.systemName {
            self.init(systemName: systemName)
        } else {
            self.init(icon.rawValue, bundle: .designSystem)
        }
    }
}
