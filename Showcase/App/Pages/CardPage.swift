import SwiftUI

/// Short texts that lead to further ones.
struct CardPage: View {
    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Mit Ziel", name: "card-links") { ArticleCards() }
            Example("Ohne Ziel", name: "card-plain") { TypefaceCards() }
            Example("Betont und verbunden", name: "card-joined") { WayCards() }
            Example("Betont, mit einem Link im Text", name: "card-emphasis-link") { OverlayCards() }
        }
    }
}
