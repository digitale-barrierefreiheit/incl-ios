import Testing
import UIKit

@testable import DbfUI

/// A page scrolls up and down to a part, wherever the part stands between the edges of the window.
@MainActor
struct VerticalScrollingTests {
    /// The page scrolls until the part stands at its lower edge, also if the part begins beyond the 514
    /// points that UIKit takes for the width of the content.
    ///
    /// - Parameter start: How far from the left edge of the window the part begins.
    @Test(arguments: [0, 500, 520, 800])
    func showsAPart(from start: CGFloat) {
        let page = page()
        page.scrollVertically(to: CGRect(x: start, y: 1000, width: 2, height: 20), isAnimated: false)
        #expect(page.contentOffset == CGPoint(x: 0, y: 420))
    }

    /// The page stays where it is if people see the part already.
    @Test func keepsStill() {
        let page = page()
        page.contentOffset.y = 900
        page.scrollVertically(to: CGRect(x: 800, y: 1000, width: 2, height: 20), isAnimated: false)
        #expect(page.contentOffset == CGPoint(x: 0, y: 900))
    }

    /// The page does not move to the side, neither if its content begins after a margin nor if people have
    /// moved it there.
    ///
    /// - Parameter offset: How far the page stands beside the beginning of its content.
    @Test(arguments: [-60, 200])
    func keepsItsSide(at offset: CGFloat) {
        let page = page()
        page.contentSize.width = 1200
        page.contentInset.left = max(0, -offset)
        page.contentOffset.x = offset
        page.scrollVertically(to: CGRect(x: 0, y: 1000, width: 2, height: 20), isAnimated: false)
        #expect(page.contentOffset == CGPoint(x: offset, y: 420))
    }

    /// Creates a long page in a wide window, as SwiftUI describes it to UIKit beside a sidebar: its content
    /// begins at the sidebar and ends at the edge of the window, but only its width is known.
    ///
    /// - Returns: The page. A test keeps it in a variable, for the reason that `OpenPage` names.
    private func page() -> UIScrollView {
        let page = UIScrollView(frame: CGRect(x: 0, y: 0, width: 834, height: 600))
        page.contentSize = CGSize(width: 514, height: 2000)
        return page
    }
}
