/// What the showcase shows when it starts.
///
/// People begin with the list of all pages. Tests and scripts wish for something else.
enum Start {
    /// The list of all pages, or one of them at once.
    case catalog(Page?)

    /// Every example alone, one after the other, beginning with the first one of a page.
    case exhibition(from: Page = .button)

    /// Where a test names the page.
    private static let pageKey = "SHOWCASE_PAGE"

    /// Where a test writes that every example has to stand alone.
    private static let exhibitionKey = "SHOWCASE_EXHIBITION"

    /// Reads the wish of a test.
    ///
    /// - Parameter environment: What the test has handed over to the app.
    init(environment: [String: String]) {
        let page = environment[Self.pageKey].flatMap(Page.init)
        if let page, environment[Self.exhibitionKey] != nil {
            self = .exhibition(from: page)
        } else {
            self = .catalog(page)
        }
    }

    /// The wish, as a test hands it over to the app.
    var environment: [String: String] {
        switch self {
        case .catalog(nil): [:]
        case .catalog(let page?): [Self.pageKey: page.rawValue]
        case .exhibition(let page): [Self.pageKey: page.rawValue, Self.exhibitionKey: "YES"]
        }
    }
}
