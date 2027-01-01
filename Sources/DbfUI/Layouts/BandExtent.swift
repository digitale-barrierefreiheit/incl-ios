import SwiftUI

/// How far a band reaches from the beginning of a page to the edge of the window.
struct BandExtent: Equatable {
    /// The width of the band on the page.
    var onPage: CGFloat = 0

    /// How much further the band goes on where lines end.
    ///
    /// Beside the camera of a phone that lies on its side, the page ends before the window does.
    var besidePage: CGFloat = 0

    /// Both together.
    var width: CGFloat {
        onPage + besidePage
    }
}

/// The way in which a band finds out how far it reaches.
extension BandExtent {
    /// Measures a band.
    ///
    /// - Parameter band: The place of the band.
    init(_ band: GeometryProxy) {
        self.init(onPage: band.size.width, besidePage: band.safeAreaInsets.trailing)
    }
}
