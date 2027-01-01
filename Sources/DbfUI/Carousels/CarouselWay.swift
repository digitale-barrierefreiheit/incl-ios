import SwiftUI

/// A way through a carousel, one item back or on.
struct CarouselWay {
    /// Names the item to which it leads, such as „Nächstes Foto“.
    let label: LocalizedStringKey

    /// Where it leads.
    let direction: DbfButtonDirection

    /// Whether there is an item in this direction.
    let isOpen: Bool

    /// Says which items people see now, and so why they cannot go further.
    let number: String

    /// Takes the step.
    let takeStep: @MainActor () -> Void
}

/// What VoiceOver says about the buttons of a carousel.
extension View {
    /// Says that a button leads nowhere, and why.
    ///
    /// People can press it all the same, and it keeps the focus. The system would call it unavailable only if
    /// they could not.
    ///
    /// - Parameter way: Where the button leads.
    /// - Returns: The button with its state.
    func accessibilityState(of way: CarouselWay) -> some View {
        accessibilityValue(Words.unavailable(isOn: nil, because: Text(way.number)), isEnabled: !way.isOpen)
    }
}
