import SwiftUI

/// Lets people open the link of a text with a keyboard, their voice or an assistive app, such as VoiceOver.
///
/// For all of them, the whole text is a single element, and iOS presses it in the middle of its link. If the
/// link goes on in the next line, nothing may stand there. Before iOS 27, a keyboard would skip the text. It
/// does so with every control that nobody can use, and so with this text if an app disables it.
struct LinkOfWholeText: ViewModifier {
    /// The link, or nothing if the text has none.
    let link: LinkInText?

    /// What opens links here.
    @Environment(\.openURL) private var openURL

    /// Whether people can use the link.
    @Environment(\.isEnabled) private var isEnabled

    /// Gives the text the name and the action of its link.
    ///
    /// - Parameter content: The text.
    /// - Returns: The text as people see it.
    func body(content: Content) -> some View {
        if let link {
            content
                .accessibilityRespondsToUserInteraction(isEnabled)
                .accessibilityInputLabels([Text(link.words)])
                .accessibilityAction { openURL(link.address) }
        } else {
            content
        }
    }
}
