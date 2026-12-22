import DbfUI
import SwiftUI

/// An app that shows every component and every layout of the library, so that people can try them out.
@main
struct ShowcaseApp: App {
    /// What a test or a script wants to see.
    private let request = LaunchRequest(environment: ProcessInfo.processInfo.environment)

    /// The catalog, or one example alone.
    var body: some Scene {
        WindowGroup {
            if let page = request.page, let example = request.example {
                PageView(page: page).environment(\.requestedExample, example)
            } else {
                Catalog(firstPage: request.page)
            }
        }
    }
}
