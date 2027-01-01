import DbfUI
import SwiftUI

/// A picture of a slide, with a mark at its edge as on every slide of the association.
struct SlidePicture: View {
    /// The slide.
    let slide: Slide

    /// The title, and below it the other words.
    var body: some View {
        DrawnPicture(description: slide.title, width: 640) {
            VStack(alignment: .leading, spacing: DbfTokens.Sizes.space3) {
                Text(slide.title).dbfTextStyle(.heading2).foregroundStyle(.dbf(.heading))
                ForEach(slide.lines, id: \.self) { Text($0).dbfTextStyle(.lead) }
            }
            .padding(DbfTokens.Sizes.space12)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .background(.dbf(.background))
        }
    }
}
