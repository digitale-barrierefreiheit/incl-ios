import XCTest

/// An example of the showcase and the page on which it stands.
@MainActor
struct Exhibit {
    /// The page.
    let page: Page

    /// The name of the example.
    let name: String

    /// Visits every page and writes down its examples.
    ///
    /// - Returns: All examples of the showcase.
    static func all() -> [Exhibit] {
        Page.allCases.flatMap { page in
            XCUIApplication.launched(page: page).exampleNames.map { Exhibit(page: page, name: $0) }
        }
    }

    /// Starts the showcase with this example alone.
    ///
    /// - Returns: The running showcase.
    func launched() -> XCUIApplication {
        .launched(page: page, example: name)
    }
}
