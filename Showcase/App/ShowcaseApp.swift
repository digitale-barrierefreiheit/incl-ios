import DbfUI
import SwiftUI

/// An app that shows every component and every layout of the library, so that people can try them out.
@main
struct ShowcaseApp: App {
    /// What people see first.
    private let start = Start(environment: ProcessInfo.processInfo.environment)

    /// The catalog, or the exhibition for tests and scripts.
    var body: some Scene {
        WindowGroup {
            switch start {
            case .catalog(let page): Catalog(firstPage: page)
            case .exhibition(let page, let mode): Exhibition(firstPage: page, mode: mode)
            }
        }
    }
}
