import DbfUI
import SwiftUI
import TipKit

/// An app that shows every component and every layout of the library, so that people can try them out.
@main
struct ShowcaseApp: App {
    /// What people see first.
    private let start = Start(environment: ProcessInfo.processInfo.environment)

    /// Lets every tip appear anew, also one that somebody has closed before.
    ///
    /// If the system refuses this, the showcase only lacks its tip.
    init() {
        try? Tips.resetDatastore()
        try? Tips.configure()
    }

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
