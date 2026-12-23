import UIKit

/// The pictures of symbols for the parts of the system that need UIKit.
extension UIImage {
    /// Loads the picture of a symbol, from the system or from the design system.
    ///
    /// - Parameter icon: What the symbol means.
    package convenience init?(dbf icon: DbfIcon) {
        if let systemName = icon.systemName {
            self.init(systemName: systemName)
        } else {
            self.init(named: icon.rawValue, in: .designSystem, with: nil)
        }
    }
}
