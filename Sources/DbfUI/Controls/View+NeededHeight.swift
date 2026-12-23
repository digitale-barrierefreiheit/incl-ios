import SwiftUI

/// Room for all words of a component.
extension View {
    /// Lets a component take the height that its words need, whatever the page offers.
    ///
    /// A page that does not scroll shares its height among its parts as if every text could do with less. It
    /// then cuts words off even where there is room for all of them.
    ///
    /// - Returns: The component with all of its lines.
    func takingNeededHeight() -> some View {
        fixedSize(horizontal: false, vertical: true)
    }
}
