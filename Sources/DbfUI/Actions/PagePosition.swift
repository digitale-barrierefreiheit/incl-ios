import UIKit

/// How far a page is scrolled at one moment.
struct PagePosition {
    /// How far a page may stand from its place because its parts have got new sizes.
    private static let tolerance = 1.0

    /// What the page is known by.
    let page: ObjectIdentifier

    /// How far it is scrolled.
    let offset: CGPoint

    /// How far it can be scrolled at most.
    let limit: CGPoint

    /// How much of its height people see above a bar or a keyboard at its lower end.
    let visibleHeight: CGFloat

    /// Tells whether somebody has scrolled the page since a former moment.
    ///
    /// A page also moves by itself: when a keyboard opens or closes, and when it becomes too short to stay
    /// where it was.
    ///
    /// - Parameter former: How far it was scrolled then.
    /// - Returns: Whether neither of them explains where it stands now.
    func isScrolled(since former: PagePosition) -> Bool {
        page == former.page
            && visibleHeight == former.visibleHeight
            && !(Self.stays(at: offset.x, since: former.offset.x, limit: limit.x)
                && Self.stays(at: offset.y, since: former.offset.y, limit: limit.y))
    }

    /// Tells whether a page stands where nobody has scrolled it, in one direction.
    ///
    /// - Parameters:
    ///   - offset: How far it is scrolled now.
    ///   - former: How far it was scrolled before.
    ///   - limit: How far it can be scrolled now.
    /// - Returns: Whether it is still at the same place, or on the way back to its new end.
    private static func stays(at offset: CGFloat, since former: CGFloat, limit: CGFloat) -> Bool {
        (min(former, limit) - tolerance...former + tolerance).contains(offset)
    }
}

/// The position of a page at this moment.
extension PagePosition {
    /// Notes how far a page is scrolled now.
    ///
    /// - Parameter page: The page.
    @MainActor
    init(of page: UIScrollView) {
        let room = page.bounds.inset(by: page.adjustedContentInset).size
        let start = CGPoint(x: -page.adjustedContentInset.left, y: -page.adjustedContentInset.top)
        self.init(
            page: ObjectIdentifier(page),
            offset: page.contentOffset,
            limit: CGPoint(
                x: start.x + max(0, page.contentSize.width - room.width),
                y: start.y + max(0, page.contentSize.height - room.height)
            ),
            visibleHeight: page.bounds.height - page.adjustedContentInset.bottom
        )
    }
}
