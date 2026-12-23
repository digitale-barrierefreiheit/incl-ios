import UIKit

/// Pages, which people scroll up and down.
extension UIScrollView {
    /// Scrolls up or down until people see a part.
    ///
    /// Nothing moves if they see it already. UIKit gets to know only how high the part stands, because it
    /// ignores what stands beside the content. Next to a sidebar, or to the camera of a phone that lies on
    /// its side, SwiftUI tells it how wide the content is, but not that it begins further inside. What stands
    /// at its other end then seems to stand beside it.
    ///
    /// - Parameters:
    ///   - part: The place of the part on the page.
    ///   - isAnimated: Whether people see the page move.
    func scrollVertically(to part: CGRect, isAnimated: Bool) {
        let start = max(0, contentOffset.x)
        scrollRectToVisible(
            CGRect(x: start, y: part.minY, width: 1, height: part.height),
            animated: isAnimated
        )
    }
}
