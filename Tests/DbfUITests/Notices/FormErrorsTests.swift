import Testing

@testable import DbfUI

/// A form keeps the errors of the last check.
struct FormErrorsTests {
    /// The fields of a form.
    private enum Field {
        /// The address for messages.
        case email

        /// Whether somebody comes to the place or joins online.
        case participation
    }

    /// The errors keep the order of the fields, and each field gets its own message.
    @Test func keepsTheOrderOfTheFields() {
        let errors = DbfFormErrors<Field>([
            (.participation, "Wähle eine Art."), (.email, "Gib eine Adresse ein."),
        ])
        #expect(errors.all.map(\.field) == [.participation, .email])
        #expect(errors[.email] == "Gib eine Adresse ein.")
        #expect(!errors.isEmpty)
    }

    /// Without errors, no field has a message.
    @Test func isEmptyWithoutErrors() {
        let errors = DbfFormErrors<Field>()
        #expect(errors.isEmpty)
        #expect(errors[.email] == nil)
    }

    /// Whoever sends a form twice with the same error is led to it twice.
    @Test func tellsChecksApart() {
        let messages: [(Field, String)] = [(.email, "Gib eine Adresse ein.")]
        let first = DbfFormErrors(messages)
        let second = DbfFormErrors(messages)
        #expect(first.check != second.check)
    }

    /// The page scrolls to the field and not to the error in the summary, which stands above it.
    ///
    /// - Throws: An error if there is none to look at.
    @Test func setsErrorsApartFromTheirFields() throws {
        let errors = DbfFormErrors<Field>([(.email, "Gib eine Adresse ein.")])
        let error = try #require(errors.all.first)
        #expect(AnyHashable(error.id) != AnyHashable(Field.email))
    }
}
