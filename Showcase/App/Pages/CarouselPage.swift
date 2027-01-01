import SwiftUI

/// Pictures and cards that people look at one after the other.
struct CarouselPage: View {
    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Bilder mit Pfeilen und Punkten", name: "carousel") { AidPictures(haveCaptions: true) }
            Example("Buttons mit Wörtern", name: "carousel-words") { Talk() }
            Example("Pfeile neben den Bildern", name: "carousel-arrows-beside") {
                AidPictures(areArrowsBeside: true)
            }
            Example("Termine als Cards", name: "carousel-cards") { EventCarousel() }
        }
    }
}
