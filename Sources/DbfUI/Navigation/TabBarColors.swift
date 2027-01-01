import SwiftUI
import UIKit

/// Gives the tab bar around it the colors that SwiftUI cannot change.
///
/// Before iOS 26, the system shows the areas that are not the current one in a pale gray. The numbers at the
/// symbols are white on red in every version, which is hard to read and looks like a warning. The view itself
/// shows nothing.
struct TabBarColors<Area: Hashable>: UIViewControllerRepresentable {
    /// How the numbers at the symbols look.
    let counts: CountLook

    /// The areas in the bar, by the names that the app gives them.
    ///
    /// An app may add one while it runs, or put it in the place of another one, such as after somebody has
    /// signed in. The system knows nothing of our colors there.
    let areas: [Area]

    /// Creates what finds the bar.
    ///
    /// - Parameter context: The surroundings.
    /// - Returns: A controller without content.
    func makeUIViewController(context: Context) -> TabBarPainter {
        TabBarPainter(counts: counts)
    }

    /// Hands over how the numbers look now.
    ///
    /// - Parameters:
    ///   - painter: The controller without content.
    ///   - context: The surroundings.
    func updateUIViewController(_ painter: TabBarPainter, context: Context) {
        painter.counts = counts
    }
}
