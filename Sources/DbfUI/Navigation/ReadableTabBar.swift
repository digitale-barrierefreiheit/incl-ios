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
    /// Colors the bar before people see it.
    ///
    /// Any later, a navigation that appears in a running app would keep the gray of the system until people
    /// go to another area.
    ///
    /// - Parameter animated: Whether the area appears with a motion.
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tabBarController?.tabBar.unselectedItemTintColor = UIColor(.textMuted)
    }
}
