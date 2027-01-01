import SwiftUI
import UIKit

/// The pictures of symbols for the parts of the system that need UIKit.
extension UIImage {
    /// Loads the picture of a symbol, from the system or from the design system.
    ///
    /// - Parameters:
    ///   - icon: What the symbol means.
    ///   - direction: The reading direction, which some symbols follow.
    package convenience init?(dbf icon: DbfIcon, in direction: LayoutDirection) {
        let traits = UITraitCollection(layoutDirection: UITraitEnvironmentLayoutDirection(direction))
        if let systemName = icon.systemName {
            self.init(systemName: systemName, compatibleWith: traits)
        } else {
            self.init(named: icon.rawValue, in: .designSystem, compatibleWith: traits)
        }
    }
}
