import SwiftUI

/// What a button learns from the row in which it stands.
extension EnvironmentValues {
    /// The hints that the row shows for its buttons.
    ///
    /// Any other hint stays with its own button. So none gets lost where the row does not find the button,
    /// such as in a sheet that opens from the row, even if a button in the row has the same reason.
    @Entry var hintsShownByRow: [ButtonHint] = []
}
