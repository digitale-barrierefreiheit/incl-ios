import CoreGraphics
import Testing

@testable import DbfUI

/// A notice stands right below the control that it answers, or in the place of one that has vanished.
struct AnswerPlaceTests {
    /// Where people have used a control, in a window that is 640 points high.
    private static let control = CGRect(x: 20, y: 300, width: 200, height: 48)

    /// Tells whether a notice may answer the control.
    ///
    /// - Parameters:
    ///   - distance: How far it begins below the upper edge of the control. Above it, the number is negative.
    ///   - control: Where the control stands.
    /// - Returns: Whether it may.
    private func isAnswer(from distance: CGFloat, to control: CGRect = Self.control) -> Bool {
        let notice = Self.control.offsetBy(dx: 0, dy: distance).insetBy(dx: -20, dy: 0)
        return AnswerPlace(notice: notice, windowHeight: 640).answers(control)
    }

    /// Right below the control, on both sides of a hint, or a little above it.
    ///
    /// - Parameter distance: How far the notice begins below the upper edge of the control.
    @Test(arguments: [CGFloat(56), 200, -120, 688])
    func answersNearTheControl(from distance: CGFloat) {
        #expect(isAnswer(from: distance))
    }

    /// Whoever has used a control elsewhere has gone on from the one that the notice answers.
    ///
    /// - Parameter distance: How far the notice begins below the upper edge of the control.
    @Test(arguments: [CGFloat(689), -689, 5_000])
    func answersNothingFarAway(from distance: CGFloat) {
        #expect(!isAnswer(from: distance))
    }

    /// A control that vanishes with what it has deleted leaves its place to the notice.
    @Test func answersAControlThatIsGone() {
        #expect(isAnswer(from: 5_000, to: .null))
    }
}
