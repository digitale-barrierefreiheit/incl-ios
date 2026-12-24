import SwiftUI

/// A control at which people start an action, such as a button.
///
/// The notice that answers finds the control through ``LastAction`` and brings it into view, too.
struct ActionStart<Control: View>: View {
    /// Builds the control, which calls the function as soon as people use it.
    @ViewBuilder let control: (_ begin: @escaping @MainActor () -> Void) -> Control

    /// The place of the control on the page.
    @State private var place = Place()

    /// The control.
    ///
    /// Behind it, the library marks its place and watches whether people go on to something else, but only as
    /// long as they wait.
    var body: some View {
        control { LastAction.shared.begin(at: place) }
            .background {
                if LastAction.shared.control === place { ActionWatch().marked(as: place) }
            }
    }
}
