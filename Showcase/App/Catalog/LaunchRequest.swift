/// What a test or a script wants to see when it starts the app.
struct LaunchRequest {
    /// The page that opens at once, if any.
    let page: Page?

    /// The name of the example that stands alone for its picture, if any.
    let example: String?

    /// Reads the request.
    ///
    /// - Parameter environment: What the test or the script has handed over.
    init(environment: [String: String]) {
        page = environment["SHOWCASE_PAGE"].flatMap(Page.init)
        example = environment["SHOWCASE_EXAMPLE"]
    }
}
