import SwiftUI

/// Words that lead nowhere.
extension View {
    /// Gives words their color, also an address among them, and leaves every tap to the control around them.
    ///
    /// SwiftUI makes a link out of every address in a `LocalizedStringKey`, such as the one of an example in
    /// a hint. In the color of links, nobody could read it on a filled button, and a tap on it would lead out
    /// of the app instead of starting the action.
    ///
    /// - Parameter color: The color of all words.
    /// - Returns: The words without links.
    func withoutLinks(in color: DbfColorRole) -> some View {
        foregroundStyle(color).tint(color).allowsHitTesting(false)
    }
}
