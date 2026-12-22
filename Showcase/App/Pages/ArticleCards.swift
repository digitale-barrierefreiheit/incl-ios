import DbfUI
import SwiftUI

/// Cards that lead to articles.
struct ArticleCards: View {
    /// The part of the website with articles.
    private static let articles = URL(string: "https://digitale-barrierefreiheit.org/wissenswertes")

    /// A card for each article.
    var body: some View {
        DbfCardList {
            DbfCard("Overlay-Tools sind keine Lösung", destination: Self.articles) {
                Text(
                    """
                    Overlay-Tools wirken auf den ersten Blick hilfreich – doch sie schaffen keine \
                    echte Barrierefreiheit und können bestehende Probleme sogar verschärfen.
                    """
                )
            }
            DbfCard("Anbietervergleich", destination: Self.articles) {
                Text(
                    """
                    Wir haben nachgefragt und zeigen, welche Dienstleister wirklich helfen, \
                    Barrieren abzubauen.
                    """
                )
            }
        }
    }
}
