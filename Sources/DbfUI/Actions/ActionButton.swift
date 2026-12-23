import SwiftUI

/// A button of the system at which an action begins.
struct ActionButton<Label: View>: View {
    /// What happens when somebody presses the button.
    let action: () -> Void

    /// What stands on the button.
    @ViewBuilder let label: Label

    /// The button.
    var body: some View {
        ActionStart { begin in
            Button {
                begin()
                action()
            } label: {
                label
            }
        }
    }
}
