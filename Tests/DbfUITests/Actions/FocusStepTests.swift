import Testing
import UIKit

@testable import DbfUI

/// Only people who move the focus of VoiceOver or of a keyboard away from a control have gone on to something
/// else.
struct FocusStepTests {
    /// Where the control stands on the screen.
    private static let control = CGRect(x: 16, y: 100, width: 200, height: 44)

    /// VoiceOver reads what stands below or beside the control.
    ///
    /// - Parameter element: Where the element stands that VoiceOver reads now.
    @Test(arguments: [
        CGRect(x: 16, y: 144, width: 200, height: 44),
        CGRect(x: 216, y: 100, width: 100, height: 44),
    ])
    func leavesForAnotherElement(_ element: CGRect) {
        let step = FocusStep(isMadeByPeople: true, element: element, moment: .now)
        #expect(step.leaves(Self.control))
    }

    /// VoiceOver reads the control, whose element may be a little larger or smaller than what people see.
    ///
    /// - Parameter element: Where the element of the control stands.
    @Test(arguments: [control, control.insetBy(dx: -8, dy: -4), control.insetBy(dx: 60, dy: 10)])
    func staysAtTheControl(_ element: CGRect) {
        let step = FocusStep(isMadeByPeople: true, element: element, moment: .now)
        #expect(!step.leaves(Self.control))
    }

    /// Switch Control goes through a page by itself, while people wait.
    @Test func overlooksAFocusThatMovesByItself() {
        let step = FocusStep(isMadeByPeople: false, element: .zero, moment: .now)
        #expect(!step.leaves(Self.control))
    }

    /// A key leads to another element.
    ///
    /// If the system looks for one by itself, because the former has gone, the step has no direction.
    ///
    /// - Parameters:
    ///   - direction: The direction of the step.
    ///   - isMadeByPeople: Whether people have pressed a key for it.
    /// - Throws: An error if nobody hears of the step.
    @MainActor
    @Test(arguments: [(UIFocusHeading.next, true), (.down, true), (UIFocusHeading(), false)])
    func hearsOfAKeyboard(direction: UIFocusHeading, isMadeByPeople: Bool) throws {
        let step = try #require(FocusStep(ToldStep(to: Self.control, in: direction).news))
        #expect(step.isMadeByPeople == isMadeByPeople)
        #expect(step.element == Self.control)
    }
}
