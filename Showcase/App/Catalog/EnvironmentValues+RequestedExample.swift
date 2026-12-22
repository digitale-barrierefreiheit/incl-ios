import SwiftUI

/// What a page knows about the request of a test or a script.
extension EnvironmentValues {
    /// The name of the only example that somebody wants to see, if any.
    @Entry var requestedExample: String? = nil
}
