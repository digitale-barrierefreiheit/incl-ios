import SwiftUI

/// Where people see how much waits in an area of an app.
enum CountPlace {
    /// In a dot at the symbol of the area.
    case atSymbol

    /// In parentheses behind the name of the area.
    ///
    /// At the upper edge of an iPad, the areas have no symbols. iOS shows a dot there too, but always in
    /// white on red, which many people can hardly read.
    case behindName

    /// Finds the place in the bar that iOS chooses for a window.
    ///
    /// The window alone does not tell which one this is: that of a large iPhone is wide as well when it lies
    /// on its side, and its areas stay at the lower edge.
    ///
    /// - Parameters:
    ///   - isOnIPad: Whether the app runs on an iPad.
    ///   - windowWidth: Whether the window is narrow or wide.
    init(isOnIPad: Bool, windowWidth: UserInterfaceSizeClass?) {
        self = isOnIPad && windowWidth == .regular ? .behindName : .atSymbol
    }
}
