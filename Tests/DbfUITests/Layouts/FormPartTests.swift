import CoreGraphics
import Testing

@testable import DbfUI

/// People see in a form what belongs together, because its parts stand differently far apart.
struct FormPartTests {
    /// Fields stand closer together than groups, and groups closer than sections.
    ///
    /// - Parameters:
    ///   - part: Which parts follow each other.
    ///   - room: The room between them.
    @Test(arguments: [(FormPart.field, 32), (.group, 48), (.section, 64)] as [(FormPart, CGFloat)])
    func sets(part: FormPart, apart room: CGFloat) {
        #expect(FormPart.rooms(above: [part, part]) == [0, room])
    }

    /// Two different neighbors keep the larger distance, whichever comes first.
    @Test func keepsTheLargerDistance() {
        #expect(FormPart.rooms(above: [.field, .group, .field, .section, .field]) == [0, 48, 48, 64, 64])
    }

    /// Answers below each other stay further away from an error message than from a question alone, so that
    /// nobody takes the message for a part of the first answer.
    @Test func setsAnswersApartFromAnErrorMessage() {
        #expect(FormPart.group.roomAboveAnswers(hasError: false) == 16)
        #expect(FormPart.group.roomAboveAnswers(hasError: true) == 24)
    }

    /// Answers in one row stand as close to their question as a field.
    ///
    /// - Parameter hasError: Whether an error message stands above them.
    @Test(arguments: [true, false])
    func keepsRowsOfAnswersClose(hasError: Bool) {
        #expect(FormPart.field.roomAboveAnswers(hasError: hasError) == 8)
    }

    /// Nothing takes room in a form without parts.
    @Test func vanishesWithoutParts() {
        #expect(FormPart.rooms(above: []).isEmpty)
    }
}
