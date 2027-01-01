import SwiftUI

/// A control at which people start an action, such as a button.
///
/// The notice that answers finds the control through ``LastAction`` and brings it into view, too.
struct ActionStart<Control: View>: View {
    /// Builds the control, which calls the function as soon as people use it.
    ///
    /// The function tells a button whether the press counts.
    @ViewBuilder let control: (_ begin: @escaping @MainActor () -> Bool) -> Control

    /// The place of the control on the page.
    @State private var place = Place()

    /// The control, whose place is known from the beginning.
    ///
    /// If something appeared behind the control when people use it, VoiceOver would lose the element that it
    /// has just read.
    var body: some View {
        control(begin).marked(as: place)
    }

    /// Remembers that an action begins at this control.
    ///
    /// - Returns: Whether it should. The second tap of a double tap counts for nothing if the first one has
    ///   put this control in the place of another.
    private func begin() -> Bool {
        guard LastPress.shared.isFollowed(by: Press(of: place)) else { return false }
        LastAction.shared.begin(at: place)
        return true
    }
}
