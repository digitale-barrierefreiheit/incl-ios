import XCTest

/// Whoever sends a form with errors finds each of them.
@MainActor
final class ErrorSummaryTests: XCTestCase {
    /// What is wrong with the address.
    private static let emailError = "Gib die E-Mail-Adresse mit @ ein"

    /// What is missing in the question below it.
    private static let participationError = "Wähle aus, ob du vor Ort"

    /// Sends a form without filling it in.
    ///
    /// - Parameters:
    ///   - example: The name of the example that shows the form.
    ///   - page: The page on which it stands.
    /// - Returns: The showcase with the summary of the errors.
    private func sentForm(
        _ example: String = "error-summary-form",
        on page: Page = .errorSummary
    ) -> XCUIApplication {
        let app = XCUIApplication.launched(at: .catalog(page))
        app.example(example).buttons["Anmeldung absenden"].tap()
        return app
    }

    /// The summary appears at once and names what has happened.
    func testNamesTheErrors() {
        let app = sentForm()
        let title = app.element(named: "Fehler: Deine Anmeldung wurde nicht gesendet.")
        XCTAssert(title.waitForExistence(timeout: .patience))
        XCTAssert(title.isHittable)
    }

    /// The first error leads into its field, where people can write at once.
    func testLeadsToATextField() {
        let app = sentForm()
        app.element(.button, named: Self.emailError).tap()
        app.write("lea@example.org")
        XCTAssertEqual(app.element(.textField, named: "E-Mail-Adresse").value as? String, "lea@example.org")
    }

    /// The second error shows the question to which it belongs.
    func testLeadsToAQuestion() {
        let app = sentForm()
        app.element(.button, named: Self.participationError).tap()
        XCTAssert(app.element(named: "Vor Ort").isHittable)
    }

    /// An error in a section leads into it, although a dropdown opens no keyboard that would show it.
    func testLeadsIntoASection() {
        let app = sentForm("form-sections", on: .form)
        app.element(.button, named: "Wähle dein Bundesland aus.").tap()
        let dropdown = app.element(.button, named: "In welchem Bundesland wohnst du?")
        let isShown = NSPredicate(format: "isHittable == true")
        wait(for: [expectation(for: isShown, evaluatedWith: dropdown)], timeout: .patience)
    }
}
