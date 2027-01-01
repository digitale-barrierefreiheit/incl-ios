import CoreGraphics
import Testing

@testable import DbfUI

/// A page tells whether somebody has scrolled it or whether it has moved by itself.
@MainActor
struct PagePositionTests {
    /// What the page is known by.
    private let page = Place()

    /// What another page is known by.
    private let otherPage = Place()

    /// Notes how far a page is scrolled.
    ///
    /// - Parameters:
    ///   - offset: How far down it is scrolled.
    ///   - limit: How far down it can be scrolled.
    ///   - visibleHeight: How much of its height people see.
    ///   - page: What the page is known by, or nothing for the usual one.
    /// - Returns: The position.
    private func position(
        _ offset: CGFloat,
        limit: CGFloat = 2000,
        visibleHeight: CGFloat = 700,
        on page: Place? = nil
    ) -> PagePosition {
        PagePosition(
            page: ObjectIdentifier(page ?? self.page),
            offset: CGPoint(x: 0, y: offset),
            limit: CGPoint(x: 0, y: limit),
            visibleHeight: visibleHeight
        )
    }

    /// Somebody has scrolled a page that stands elsewhere, up, down or to a side.
    @Test func isScrolledIfItStandsElsewhere() {
        #expect(position(900).isScrolled(since: position(600)))
        #expect(position(300).isScrolled(since: position(600)))
        let aside = PagePosition(
            page: ObjectIdentifier(page),
            offset: CGPoint(x: 320, y: 600),
            limit: CGPoint(x: 640, y: 2000),
            visibleHeight: 700
        )
        #expect(aside.isScrolled(since: position(600)))
    }

    /// Nobody has scrolled a page that stands where it was, or that has only set its parts anew.
    @Test func isNotScrolledIfItStandsStill() {
        #expect(!position(600).isScrolled(since: position(600)))
        #expect(!position(600.3).isScrolled(since: position(600)))
    }

    /// A page that becomes too short goes back to its new end by itself, sometimes in several steps.
    ///
    /// Whoever scrolls it even further up does so on purpose.
    @Test func movesByItselfIfItGetsTooShort() {
        #expect(!position(500, limit: 500).isScrolled(since: position(600)))
        #expect(!position(560, limit: 500).isScrolled(since: position(600)))
        #expect(position(200, limit: 500).isScrolled(since: position(600)))
    }

    /// A keyboard moves the page as well, when it opens and when it closes.
    @Test func movesByItselfWithAKeyboard() {
        #expect(!position(900, visibleHeight: 400).isScrolled(since: position(600)))
        #expect(!position(600).isScrolled(since: position(900, visibleHeight: 400)))
    }

    /// Two pages, such as a sheet and what lies behind it, tell nothing about each other.
    @Test func isNotScrolledIfItIsAnotherPage() {
        #expect(!position(900, on: otherPage).isScrolled(since: position(600)))
    }
}
