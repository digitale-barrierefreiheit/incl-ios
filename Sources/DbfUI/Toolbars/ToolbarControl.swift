import SwiftUI

/// A button in a toolbar, which people can also press while it can do nothing: it then says why.
struct ToolbarControl: View {
    /// What stands on the button.
    let words: ChoiceWords

    /// The ends of the button that are round where it touches no other one.
    let roundedEnds: Edge.Set

    /// Whether the button is on, or nothing if it starts an action.
    var isOn: Bool?

    /// Whether the button can do something now.
    let isAvailable: Bool

    /// Why the button can do nothing now.
    let reason: LocalizedStringKey?

    /// What happens when somebody presses the button.
    let action: () -> Void

    /// How the toolbar around the button looks.
    @Environment(\.toolbar) private var toolbar

    /// Whether a pointer rests on the button.
    @State private var isUnderPointer = false

    /// Whether people read at this moment why the button can do nothing.
    @State private var isExplained = false

    /// The button.
    ///
    /// It stays the same one when it can do nothing any more. So nobody who presses it again and again loses
    /// their place. VoiceOver knows the name of a toggle already. If it found the words inside as well, it
    /// would offer a second action with this name.
    var body: some View {
        ActionStart { begin in
            Button {
                press(begin)
            } label: {
                ChoiceLabel(words: words).accessibilityHidden(isOn != nil)
            }
        }
        .buttonStyle(ToolbarButtonStyle(words: words, roundedEnds: roundedEnds, state: state))
        .onHover { isUnderPointer = $0 }
        .popover(isPresented: $isExplained) {
            if let reason { ReasonPopover(reason: reason, toolbar: state.toolbar) }
        }
        .onChange(of: isAvailable) { isExplained = false }
        .containerValue(\.toolbarButton, state)
    }

    /// What the button is and what happens to it.
    private var state: ToolbarButtonState {
        ToolbarButtonState(
            isOn: isOn,
            isAvailable: isAvailable,
            isTouched: isAvailable && isUnderPointer,
            isExplained: isExplained,
            toolbar: toolbar ?? ToolbarStyle()
        )
    }

    /// Starts the action, or says why nothing happens.
    ///
    /// - Parameter begin: Tells the library that an action begins here, and the button whether it should.
    private func press(_ begin: () -> Bool) {
        guard isAvailable else { return isExplained = reason != nil }
        if begin() { action() }
    }
}
