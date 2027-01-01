import SwiftUI

/// The words with which an app names what a carousel shows.
struct CarouselWords {
    /// The word for an item, such as „Foto“.
    let item: LocalizedStringResource

    /// The name of the button that leads back, such as „Voriges Foto“.
    let previous: LocalizedStringKey

    /// The name of the button that leads on, such as „Nächstes Foto“.
    let next: LocalizedStringKey
}
