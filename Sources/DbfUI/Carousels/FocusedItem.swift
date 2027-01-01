import SwiftUI
import UIKit

/// Knows on which item of a carousel the focus of a keyboard or of an assistive app is, such as VoiceOver.
///
/// SwiftUI tells it only to the link on a card, and a link that asks for it gets out of the reach of a
/// keyboard. But everybody can find out where on the screen the focus is.
struct FocusedItem: ViewModifier {
    /// The way from the beginning of one item to that of the next.
    let step: CGFloat

    /// The place of the item in the row, or nothing if the focus is elsewhere.
    @Binding var item: Int?

    /// The place of the whole row on the page.
    @State private var place = Place()

    /// The direction in which people read.
    @Environment(\.layoutDirection) private var direction

    /// Listens to every step of the focus.
    ///
    /// - Parameter content: The items side by side.
    /// - Returns: The items as they are.
    func body(content: Content) -> some View {
        content
            .marked(as: place)
            .onReceive(FocusStep.news) { news in
                item = FocusStep(news).flatMap { row?.item(around: $0.element) }
            }
    }

    /// The items as they stand on the screen now, or nothing if they are not on the page.
    private var row: ItemRow? {
        guard let list = place.pages.first else { return nil }
        return ItemRow(
            frame: place.frameOnScreen,
            visibleFrame: list.frameOnScreen,
            step: step,
            direction: direction
        )
    }
}
