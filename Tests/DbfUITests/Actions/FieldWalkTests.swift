import Testing
import UIKit

@testable import DbfUI

/// Whoever goes into a field or writes has gone on to something else, but not whoever only comes back from a
/// question.
@MainActor
struct FieldWalkTests {
    /// The moment of the first step.
    private static let start = ContinuousClock.now

    /// A field on the page.
    private let field = UIView()

    /// Another field, such as one in a sheet above the page.
    private let otherField = UIView()

    /// The way of people through both.
    private var walk = FieldWalk()

    /// Takes a step.
    ///
    /// - Parameters:
    ///   - step: What happens.
    ///   - field: The field in which it happens.
    ///   - isCovered: Whether something stands above the page of the field.
    ///   - seconds: How much later than the first step that is.
    /// - Returns: Whether people have gone on to something else.
    private mutating func goesOn(
        with step: FieldStep,
        in field: UIView,
        isCovered: Bool = false,
        after seconds: Double = 0
    ) -> Bool {
        walk.goesOn(with: step, in: field, isCovered: isCovered, at: Self.start + .seconds(seconds))
    }

    /// People go into a field, and each letter tells that they write.
    ///
    /// - Parameter step: What happens in the field.
    @Test(arguments: [FieldStep.begin, .change])
    mutating func hearsPeopleWhoWrite(_ step: FieldStep) {
        #expect(goesOn(with: step, in: field))
    }

    /// The end of the writing is no beginning of something else.
    @Test mutating func overlooksTheEnd() {
        #expect(!goesOn(with: .end, in: field))
    }

    /// The system closes the field for a question, and opens it again behind it, however long people read.
    @Test mutating func overlooksTheWayBackFromAQuestion() {
        #expect(!goesOn(with: .end, in: field, isCovered: true))
        #expect(!goesOn(with: .begin, in: field, after: 60))
        #expect(goesOn(with: .change, in: field, after: 60))
    }

    /// The return key closes the field, and the app opens it again at once for the next answer.
    @Test mutating func overlooksAFieldThatTheAppKeepsOpen() {
        #expect(!goesOn(with: .end, in: field))
        #expect(!goesOn(with: .begin, in: field, after: 0.9))
        #expect(goesOn(with: .change, in: field, after: 0.9))
    }

    /// Whoever goes from one field to the next has gone on, however quickly.
    @Test mutating func hearsPeopleInTheNextField() {
        _ = goesOn(with: .end, in: field)
        #expect(goesOn(with: .begin, in: otherField))
    }

    /// The system leads people back only once.
    ///
    /// Later, they go into the field by themselves.
    @Test mutating func hearsPeopleWhoComeBackLater() {
        _ = goesOn(with: .end, in: field, isCovered: true)
        _ = goesOn(with: .begin, in: field)
        _ = goesOn(with: .end, in: field)
        #expect(goesOn(with: .begin, in: field, after: 1))
    }

    /// Whoever writes in a sheet has gone on.
    ///
    /// The way back from there to the page is none of their steps.
    @Test mutating func hearsPeopleWhoWriteInASheet() {
        _ = goesOn(with: .end, in: field, isCovered: true)
        #expect(goesOn(with: .begin, in: otherField))
        _ = goesOn(with: .end, in: otherField)
        #expect(!goesOn(with: .begin, in: field))
    }

    /// The system tells every step, in a field for a single line and in one for several.
    ///
    /// - Parameters:
    ///   - name: What the system calls the step.
    ///   - step: What it means, or nothing if it is about something else.
    @Test(arguments: [
        (UITextField.textDidBeginEditingNotification, FieldStep.begin),
        (UITextView.textDidBeginEditingNotification, .begin),
        (UITextField.textDidChangeNotification, .change),
        (UITextView.textDidChangeNotification, .change),
        (UITextField.textDidEndEditingNotification, .end),
        (UITextView.textDidEndEditingNotification, .end),
        (UIResponder.keyboardDidShowNotification, nil),
    ])
    func knowsWhatTheSystemTells(_ name: Notification.Name, means step: FieldStep?) {
        #expect(FieldStep(name) == step)
    }
}
