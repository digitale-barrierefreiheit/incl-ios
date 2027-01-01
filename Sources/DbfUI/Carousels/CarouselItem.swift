import SwiftUI

/// A picture or a card in a carousel.
struct CarouselItem: Identifiable {
    /// What people see.
    let view: Subview

    /// What the picture shows, or the title of the card.
    let description: String

    /// Tells the items apart.
    var id: Subview.ID { view.id }

    /// What VoiceOver says about the item as soon as a button has brought it into view.
    var spokenDescription: String {
        [description, view.containerValues.caption].compactMap { $0 }.joined(separator: ". ")
    }
}

/// What a carousel learns from each of its pictures.
extension ContainerValues {
    /// The words below a picture.
    @Entry var caption: String? = nil
}

/// What a picture learns from the carousel around it.
extension EnvironmentValues {
    /// The width of all pictures divided by their height.
    ///
    /// Outside of a carousel with pictures, each one keeps its own format.
    @Entry var pictureFormat: CGFloat? = nil
}
