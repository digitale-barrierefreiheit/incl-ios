import SwiftUI

/// A press of a button: which one, where on the screen, how far the page was scrolled, and when.
@MainActor
struct Press {
    /// How much time may lie between the two taps of a double tap.
    private static let doubleTap = Duration.milliseconds(500)

    /// How far two buttons stand apart at least, so that nobody hits both of them.
    private static let distance = DbfTokens.Sizes.space2

    /// The button.
    let button: Place

    /// Where the button stands in its window at this moment.
    let frame: CGRect

    /// How far everything around the button is scrolled at this moment.
    ///
    /// Nothing if the page moves by itself, so that its position tells nothing about people.
    var pages: [PagePosition]

    /// When people press it.
    let moment: ContinuousClock.Instant

    /// Tells whether people have meant to press another button twice.
    ///
    /// Their first tap has changed the page, and this button stands in the same place now, such as
    /// „Rückgängig machen“ where „Löschen“ was. Whoever has scrolled this button there means it.
    ///
    /// - Parameter former: The last press that has counted.
    /// - Returns: Whether this one is the second tap of the same double tap, but has hit something else.
    func isAccident(after former: Press) -> Bool {
        let overlap = frame.intersection(former.frame)
        return button !== former.button
            && moment - former.moment < Self.doubleTap
            && min(overlap.width, overlap.height) >= Self.distance
            && !isScrolled(since: former)
    }

    /// Tells whether somebody has scrolled anything around both buttons in between.
    ///
    /// - Parameter former: The last press that has counted.
    /// - Returns: Whether somebody has.
    private func isScrolled(since former: Press) -> Bool {
        pages.contains { page in former.pages.contains { page.isScrolled(since: $0) } }
    }
}

/// The press of a button at this moment.
extension Press {
    /// Notes where a button stands now.
    ///
    /// - Parameter button: The place of the button.
    init(of button: Place) {
        self.init(
            button: button,
            frame: button.frame,
            pages: button.pages.map(PagePosition.init(of:)),
            moment: .now
        )
    }
}
