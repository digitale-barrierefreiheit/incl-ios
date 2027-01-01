import Testing

@testable import DbfUI

/// A page glides because people move it, or because the keyboard has opened.
struct GlideTests {
    /// The moment in which the keyboard opens.
    private static let opening = ContinuousClock.now

    /// The system moves the page as soon as the keyboard has opened, and people do so later.
    ///
    /// - Parameters:
    ///   - seconds: How much later the page glides.
    ///   - isMadeByPeople: Whether people move it.
    @Test(arguments: [(-0.01, false), (0.9, false), (1, true), (60, true)])
    func tellsPeopleFromTheSystem(after seconds: Double, isMadeByPeople: Bool) {
        let glide = Glide(moment: Self.opening + .seconds(seconds))
        #expect(glide.isMadeByPeople(after: Self.opening) == isMadeByPeople)
    }

    /// Where no keyboard has opened, only people let a page glide.
    @Test func belongsToPeopleWithoutAKeyboard() {
        #expect(Glide(moment: .now).isMadeByPeople(after: nil))
    }
}
