import CoreGraphics
import Testing

@testable import DbfUI

/// The second tap of a double tap counts only for the button that the first one has hit.
@MainActor
struct PressTests {
    /// The moment of the first tap.
    private static let start = ContinuousClock.now

    /// A place on the screen.
    private static let place = CGRect(x: 20, y: 100, width: 200, height: 48)

    /// What the page is known by.
    private let page = Place()

    /// The button that the first tap has hit.
    private let button = Place()

    /// The first tap, which has changed the page.
    private var first: Press {
        Press(button: button, frame: Self.place, pages: [position(600)], moment: Self.start)
    }

    /// Notes how far the page is scrolled.
    ///
    /// - Parameter offset: How far down it is scrolled.
    /// - Returns: The position.
    private func position(_ offset: CGFloat) -> PagePosition {
        PagePosition(
            page: ObjectIdentifier(page),
            offset: CGPoint(x: 0, y: offset),
            limit: CGPoint(x: 0, y: 2000),
            visibleHeight: 700
        )
    }

    /// Presses a button after the first tap.
    ///
    /// - Parameters:
    ///   - button: The button.
    ///   - frame: Where it stands then.
    ///   - offset: How far down the page is scrolled then.
    ///   - milliseconds: How much later that is.
    /// - Returns: The press.
    private func press(
        _ button: Place = Place(),
        at frame: CGRect = Self.place,
        scrolledTo offset: CGFloat = 600,
        after milliseconds: Int = 300
    ) -> Press {
        Press(
            button: button,
            frame: frame,
            pages: [position(offset)],
            moment: Self.start + .milliseconds(milliseconds)
        )
    }

    /// „Rückgängig machen“ stands where „Löschen“ was, and nobody has read it yet.
    @Test func isAnAccidentIfItHitsWhatHasTakenThePlace() {
        #expect(press().isAccident(after: first))
        #expect(press(at: Self.place.offsetBy(dx: 40, dy: -20)).isAccident(after: first))
    }

    /// Whoever presses the same button twice wants to.
    @Test func countsForTheSameButton() {
        #expect(!press(button).isAccident(after: first))
    }

    /// Whoever presses the button beside or below the first one wants to, too, however quickly.
    @Test func countsForAButtonBesideTheFirst() {
        #expect(!press(at: Self.place.offsetBy(dx: Self.place.width, dy: 0)).isAccident(after: first))
        #expect(!press(at: Self.place.offsetBy(dx: 0, dy: Self.place.height)).isAccident(after: first))
    }

    /// Whoever scrolls in between means the button that has got there, as quick as they may be.
    ///
    /// The tests of an app are that quick: they scroll to one control after the other, and each of them then
    /// stands at the lower edge of the page.
    @Test func countsAfterScrolling() {
        #expect(!press(scrolledTo: 900).isAccident(after: first))
    }

    /// Nobody has scrolled if the library itself has moved the page to an answer.
    @Test func isAnAccidentIfThePageHasMovedToAnAnswer() {
        let last = LastPress()
        #expect(last.isFollowed(by: first))
        last.expectAnswer()
        #expect(!last.isFollowed(by: press(scrolledTo: 900)))
    }

    /// Half a second later, people have seen what has changed.
    @Test func countsAfterAWhile() {
        #expect(!press(after: 500).isAccident(after: first))
    }

    /// A tap that does not count leaves no trace, so that the next one is measured by the first.
    @Test func isRememberedOnlyIfItCounts() {
        let last = LastPress()
        let other = Place()
        #expect(last.isFollowed(by: first))
        #expect(!last.isFollowed(by: press(other, after: 300)))
        #expect(last.isFollowed(by: press(other, after: 600)))
    }
}
