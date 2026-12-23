/// What the showcase shows when it starts.
///
/// People begin with the list of all pages. Tests and scripts wish for something else.
enum Start {
    /// Whether the exhibition is light or dark.
    ///
    /// The showcase sets this itself, because `xcodebuild` does not pass on the mode that a test chooses for
    /// the device.
    enum Mode: String {
        /// Dark letters on a light background.
        case light

        /// Light letters on a dark background.
        case dark
    }

    /// The list of all pages, or one of them at once.
    case catalog(Page?)

    /// Every example alone, one after the other, beginning with the first one of a page.
    case exhibition(from: Page = .button, mode: Mode = .light)

    /// Where a test names the page.
    private static let pageKey = "SHOWCASE_PAGE"

    /// Where a test names the mode of the exhibition, if it wants to see one.
    private static let exhibitionKey = "SHOWCASE_EXHIBITION"

    /// Reads the wish of a test.
    ///
    /// - Parameter environment: What the test has handed over to the app.
    init(environment: [String: String]) {
        let page = environment[Self.pageKey].flatMap(Page.init)
        if let page, let mode = environment[Self.exhibitionKey].flatMap(Mode.init) {
            self = .exhibition(from: page, mode: mode)
        } else {
            self = .catalog(page)
        }
    }

    /// The wish, as a test hands it over to the app.
    var environment: [String: String] {
        switch self {
        case .catalog(nil): [:]
        case .catalog(let page?): [Self.pageKey: page.rawValue]
        case .exhibition(let page, let mode):
            [Self.pageKey: page.rawValue, Self.exhibitionKey: mode.rawValue]
        }
    }
}
