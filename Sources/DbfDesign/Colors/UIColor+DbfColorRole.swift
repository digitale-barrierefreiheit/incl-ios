import SwiftUI
import UIKit

/// The colors of the design system for what only UIKit can color.
extension UIColor {
    /// Takes the color that a role has on a page, however people look at it.
    ///
    /// - Parameters:
    ///   - role: The purpose of the color.
    ///   - hasMoreContrast: Whether it is the stronger color in any case, not only where the device asks for
    ///     more contrast.
    package convenience init(_ role: DbfColorRole, hasMoreContrast: Bool = false) {
        self.init { traits in
            let device = Appearance(traits)
            let isStronger = hasMoreContrast || device.hasMoreContrast
            let appearance = Appearance(isDark: device.isDark, hasMoreContrast: isStronger)
            return UIColor(role.color(on: .page, in: appearance))
        }
    }
}
