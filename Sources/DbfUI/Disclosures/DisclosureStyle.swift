import SwiftUI

/// Opens the content of a disclosure at once, below a row with its title.
///
/// The style of the system would move the content, and give its symbol the accent color of the app, which is
/// hard to see on a dark surface.
struct DisclosureStyle: DisclosureGroupStyle {
    /// Puts the content below the title.
    ///
    /// VoiceOver gets the title as the system would show it, and says in its own words whether the content is
    /// open. Whoever opens or closes it goes on to something else and no longer waits for an answer.
    ///
    /// - Parameter configuration: The title, the content, and whether it is open.
    /// - Returns: The disclosure.
    func makeBody(configuration: Configuration) -> some View {
        let isExpanded = configuration.$isExpanded.onChange(LastAction.shared.forget)
        VStack(alignment: .leading, spacing: 0) {
            Button {
                isExpanded.wrappedValue.toggle()
            } label: {
                configuration.label
            }
            .buttonStyle(DisclosureTitleStyle(isExpanded: configuration.isExpanded))
            .accessibilityRepresentation {
                DisclosureGroup(isExpanded: isExpanded) {
                    EmptyView()
                } label: {
                    configuration.label
                }
                .disclosureGroupStyle(.automatic)
            }
            .modifier(SectionOpening(isOpen: configuration.$isExpanded))
            if configuration.isExpanded { configuration.content }
        }
    }
}
