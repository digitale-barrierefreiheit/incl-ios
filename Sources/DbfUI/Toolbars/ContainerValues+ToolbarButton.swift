import SwiftUI

/// What a group in a toolbar learns from each of its buttons.
extension ContainerValues {
    /// What the button is and what happens to it, or nothing for any other view.
    @Entry var toolbarButton: ToolbarButtonState? = nil
}
