import SwiftUI

/// What a row learns from each of its buttons.
extension ContainerValues {
    /// The hint of a button.
    ///
    /// A button has none if there is nothing to explain, or if only VoiceOver reads it.
    @Entry var visibleHint: ButtonHint? = nil
}
