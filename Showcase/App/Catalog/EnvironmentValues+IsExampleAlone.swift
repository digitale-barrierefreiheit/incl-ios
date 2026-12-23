import SwiftUI

/// How a page shows its examples.
extension EnvironmentValues {
    /// Whether an example has the whole screen for itself, as in the ``Exhibition``.
    @Entry var isExampleAlone: Bool = false
}
