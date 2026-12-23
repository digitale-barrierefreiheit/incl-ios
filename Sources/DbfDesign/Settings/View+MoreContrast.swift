import SwiftUI
import UIKit

/// More contrast, which an app can offer in its own settings.
extension View {
    /// Shows a whole app with more contrast to people who have asked the app for it.
    ///
    /// The colors of the design system become stronger, and the controls of the system follow. They take the
    /// color of links as their accent color. Set it on the root view of the app:
    ///
    /// ```swift
    /// WindowGroup {
    ///     NewsView().dbfMoreContrast(settings.hasMoreContrast)
    /// }
    /// ```
    ///
    /// People who have asked their device for more contrast get it in any case.
    ///
    /// - Parameter isOn: Whether people have asked the app for more contrast.
    /// - Returns: The view.
    public func dbfMoreContrast(_ isOn: Bool) -> some View {
        background {
            WindowSetting { window in
                if isOn {
                    window.traitOverrides.accessibilityContrast = .high
                } else {
                    window.traitOverrides.remove(UITraitAccessibilityContrast.self)
                }
                window.tintColor = isOn ? .strongAccent : .accent
            }
        }
    }
}

/// The accent color of a window.
extension UIColor {
    /// The color of links, which is the stronger one if people have asked their device for more contrast.
    fileprivate static let accent = UIColor(.link)

    /// The stronger color of links for people who have asked only the app for more contrast.
    ///
    /// On iOS 18, the accent color overlooks the contrast of the window in sheets, and in an app that starts
    /// with more contrast.
    fileprivate static let strongAccent = UIColor(.link, hasMoreContrast: true)
}
