import SwiftUI

/// Holds the title that people have tapped in its place, while a section above it closes.
///
/// Without it, the title would move up by the height of the text that disappears, often out of the window.
struct TitleHold: ViewModifier {
    /// The only section that is open.
    let openSection: OpenSection

    /// Scrolls the page around the accordion.
    ///
    /// - Parameter content: The sections of the accordion.
    /// - Returns: The sections as they are.
    func body(content: Content) -> some View {
        ScrollViewReader { page in
            content.onChange(of: openSection.id) { _, section in
                guard let section, let place = openSection.heldPlace else { return }
                page.scrollTo(section, anchor: place)
            }
        }
    }
}
