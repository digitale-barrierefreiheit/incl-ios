import SwiftUI

/// Opens the content of a disclosure at once, below a row with its title.
///
/// The style of the system would move the content, and give its symbol the accent color of the app, which is
/// hard to see on a dark surface.
struct DisclosureStyle: DisclosureGroupStyle {
    /// Puts the content below the title.
    ///
    /// Whoever opens or closes it goes on to something else and no longer waits for an answer.
    ///
    /// - Parameter configuration: The title, the content, and whether it is open.
    /// - Returns: The disclosure.
    func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionTitle(isOpen: configuration.$isExpanded) { isOpen in
                let isExpanded = isOpen.onChange(LastAction.shared.forget)
                DisclosureButton(isExpanded: isExpanded) { configuration.label }
            }
            if configuration.isExpanded { configuration.content }
        }
    }
}
