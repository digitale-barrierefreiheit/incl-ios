import SwiftUI

/// Places in the window through which people see a page.
extension UnitPoint {
    /// Finds the place of a title in the window, or nothing if nobody sees it or if its page does not scroll.
    ///
    /// - Parameter title: The title as it is laid out.
    init?(of title: GeometryProxy) {
        guard let window = title.bounds(of: .scrollView(axis: .vertical)) else { return nil }
        self.init(ofTitleWithHeight: title.size.height, in: window)
    }

    /// Finds the place of a title in the window, or nothing if the title stands outside of it.
    ///
    /// The page brings the title back there when it aligns this point of both. If only a piece of the title
    /// is in the window, the whole title stands in it afterwards.
    ///
    /// - Parameters:
    ///   - height: The height of the title.
    ///   - window: The window as the title sees it, whose own upper edge lies at zero.
    init?(ofTitleWithHeight height: CGFloat, in window: CGRect) {
        guard window.minY < height, window.maxY > 0 else { return nil }
        let room = window.height - height
        let share = room > 0 ? -window.minY / room : 0
        self.init(x: 0, y: min(max(share, 0), 1))
    }
}
