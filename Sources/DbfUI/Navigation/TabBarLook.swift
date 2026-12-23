import SwiftUI

/// How well the tab bar of the system shows the areas of an app.
enum TabBarLook {
    /// The names of the other areas are pale, and only its color tells the current one apart.
    case faint

    /// Everybody can read all names and sees which area is the current one.
    case clear

    /// Finds out how the system draws the bar.
    ///
    /// Before iOS 26, the bar at the lower edge of the screen is faint. Wide and high windows have it at the
    /// upper edge.
    ///
    /// - Parameters:
    ///   - windowWidth: Whether the window is narrow or wide.
    ///   - windowHeight: Whether the window is low or high.
    ///   - hasGlass: Whether the system draws its bars with Liquid Glass, as it does since iOS 26.
    init(windowWidth: UserInterfaceSizeClass?, windowHeight: UserInterfaceSizeClass?, hasGlass: Bool) {
        let isAtLowerEdge = windowWidth == .compact || windowHeight == .compact
        self = isAtLowerEdge && !hasGlass ? .faint : .clear
    }
}
