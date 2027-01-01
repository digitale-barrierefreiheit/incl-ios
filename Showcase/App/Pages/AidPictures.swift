import DbfUI
import SwiftUI

/// Five pictures of the same kind.
struct AidPictures: View {
    /// Whether a sentence below each picture says more than people see on it.
    var haveCaptions = false

    /// Whether the arrows stand beside the pictures instead of on them.
    var areArrowsBeside = false

    /// The pictures.
    var body: some View {
        DbfCarousel(
            "Symbole für fünf Hilfen",
            items: Aid.allCases,
            description: \.name,
            itemLabel: "Symbol",
            previousLabel: "Voriges Symbol",
            nextLabel: "Nächstes Symbol",
            areArrowsBeside: areArrowsBeside
        ) { aid in
            DbfCarouselItem(caption: haveCaptions ? aid.benefit : nil) {
                DrawnPicture(description: aid.name, width: 80) {
                    DbfSymbol(aid.icon)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .foregroundStyle(.dbf(.emphasisText))
                        .background(.dbf(.surfaceEmphasis))
                }
            }
        }
    }
}
