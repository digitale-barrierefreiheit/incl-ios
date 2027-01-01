import DbfUI
import SwiftUI

/// The slides of a talk, whose words also stand below them as text.
struct Talk: View {
    /// A sentence that says so, the slides and their words.
    var body: some View {
        Text("Alle Wörter der Folien stehen unter den Bildern auch als Text.")
        DbfCarousel(
            "Folien des Vortrags",
            items: Slide.talk,
            description: \.title,
            itemLabel: "Folie",
            previousLabel: "Vorige Folie",
            nextLabel: "Nächste Folie",
            showsWords: true
        ) { slide in
            DbfCarouselItem { SlidePicture(slide: slide) }
        }
        DbfDisclosure("Text aller Folien") {
            ForEach(Slide.talk) { Text($0.words) }
        }
    }
}
