import SwiftUI
import UIKit

/// Tells how high the window is, which SwiftUI keeps to itself.
///
/// The view itself shows nothing.
struct WindowHeight: UIViewRepresentable {
    /// Is told the height, again after each change.
    let tell: @MainActor (CGFloat) -> Void

    /// Creates a view that holds the ruler.
    ///
    /// SwiftUI decides about the size of the view, so the ruler stands inside.
    ///
    /// - Parameter context: The surroundings.
    /// - Returns: A view without content, which leaves every touch to others.
    func makeUIView(context: Context) -> UIView {
        let holder = UIView()
        holder.isUserInteractionEnabled = false
        holder.addSubview(WindowRuler())
        return holder
    }

    /// Tells the ruler who wants to know the height.
    ///
    /// - Parameters:
    ///   - holder: The view that holds the ruler.
    ///   - context: The surroundings.
    func updateUIView(_ holder: UIView, context: Context) {
        (holder.subviews.first as? WindowRuler)?.tell = tell
    }
}

/// A view without content that is always as high as its window.
final class WindowRuler: UIView {
    /// Is told the height, again after each change.
    var tell: @MainActor (CGFloat) -> Void = { _ in }

    /// Becomes as high as the window.
    override func didMoveToWindow() {
        super.didMoveToWindow()
        guard let window else { return }
        translatesAutoresizingMaskIntoConstraints = false
        heightAnchor.constraint(equalTo: window.heightAnchor).isActive = true
    }

    /// Tells the new height.
    override func layoutSubviews() {
        super.layoutSubviews()
        tell(bounds.height)
    }
}
