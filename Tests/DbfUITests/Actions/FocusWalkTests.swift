import CoreGraphics
import Testing

@testable import DbfUI

/// VoiceOver itself moves its focus when a page changes, and people move it afterwards.
struct FocusWalkTests {
    /// Where the control stands on the screen.
    private static let control = CGRect(x: 16, y: 100, width: 200, height: 44)

    /// Something else that VoiceOver can read.
    private static let other = control.offsetBy(dx: 0, dy: 200)

    /// The moment in which people use the control.
    private static let start = ContinuousClock.now

    /// The way of the focus since then.
    private var walk = FocusWalk()

    /// Moves the focus.
    ///
    /// - Parameters:
    ///   - element: What VoiceOver reads then.
    ///   - reach: Whether people can reach the control then.
    ///   - seconds: How much later that is.
    /// - Returns: Whether people have gone on to something else.
    private mutating func goesOn(
        to element: CGRect = Self.other,
        reach: ControlReach,
        after seconds: Double
    ) -> Bool {
        let moment = Self.start + .seconds(seconds)
        let step = FocusStep(isMadeByPeople: true, element: element, moment: moment)
        return walk.leaves(reach == .gone ? .null : Self.control, reach: reach, with: step)
    }

    /// Where the page stays as it is, the first step leads people on.
    @Test mutating func goesOnWithTheFirstStep() {
        #expect(!goesOn(to: Self.control, reach: .open, after: 0.1))
        #expect(goesOn(reach: .open, after: 0.2))
    }

    /// People answer a question that has opened above the page, however long they read it.
    @Test mutating func staysWithAQuestion() {
        #expect(!goesOn(reach: .covered, after: 0.5))
        #expect(!goesOn(reach: .covered, after: 60))
    }

    /// When the question closes, the focus goes back to the page by itself, often by way of another element.
    @Test mutating func comesBackFromAQuestion() {
        _ = goesOn(reach: .covered, after: 0.5)
        #expect(!goesOn(reach: .open, after: 5))
        #expect(!goesOn(reach: .open, after: 5.9))
        #expect(goesOn(reach: .open, after: 6))
    }

    /// If the control leaves the page, the system looks for another element, from which people read on.
    @Test mutating func readsOnWithoutTheControl() {
        #expect(!goesOn(reach: .gone, after: 0.5))
        #expect(!goesOn(reach: .gone, after: 1.4))
        #expect(goesOn(reach: .gone, after: 1.5))
    }
}
