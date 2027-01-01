import SwiftUI

/// The keys of a keyboard that lead through a carousel.
extension View {
    /// Takes the focus of a keyboard, and hears the keys that lead to another item.
    ///
    /// The number of the item in front takes it, or the dots in its place, but never the list. With the
    /// keyboard control of iOS, an arrow key moves the focus to whatever lies straight ahead, so that it
    /// would never find the buttons and links that a list with the focus covers.
    ///
    /// - Parameter follow: Follows a key, and tells whether it leads anywhere.
    /// - Returns: The view, with a little room up to its focus ring.
    func hearsCarouselKeys(_ follow: @escaping (KeyPress) -> KeyPress.Result) -> some View {
        padding(DbfTokens.Sizes.space1)
            .focusable()
            .onKeyPress(keys: [.leftArrow, .rightArrow, .home, .end], action: follow)
            .padding(-DbfTokens.Sizes.space1)
    }
}
