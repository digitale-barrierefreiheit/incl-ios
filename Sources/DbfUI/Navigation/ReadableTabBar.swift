import SwiftUI
import UIKit

/// Lets the tab bar around it show the areas that are not the current one in a color that everybody can read.
///
/// Before iOS 26, the system shows them in a pale gray, and SwiftUI offers no way to change it. The view
/// itself shows nothing.
struct ReadableTabBar: UIViewControllerRepresentable {
    /// Creates what finds the bar.
    ///
    /// - Parameter context: The surroundings.
    /// - Returns: A controller without content.
    func makeUIViewController(context: Context) -> UIViewController {
        TabBarPainter()
    }

    /// Changes nothing, because the color never changes.
    ///
    /// - Parameters:
    ///   - controller: The controller without content.
    ///   - context: The surroundings.
    func updateUIViewController(_ controller: UIViewController, context: Context) {}
}

/// Colors the tab bar in which it appears.
private final class TabBarPainter: UIViewController {
    /// Colors the bar as soon as there is one.
    ///
    /// - Parameter animated: Whether the area appears with a motion.
    override func viewIsAppearing(_ animated: Bool) {
        super.viewIsAppearing(animated)
        tabBarController?.tabBar.unselectedItemTintColor = .otherArea
    }
}

/// The colors of the tab bar.
extension UIColor {
    /// The color of the areas that are not the current one, in light and in dark mode.
    static let otherArea = UIColor { traits in
        let mode: ColorScheme = traits.userInterfaceStyle == .dark ? .dark : .light
        return UIColor(DbfColorRole.textMuted.color(on: .page, in: mode))
    }
}
