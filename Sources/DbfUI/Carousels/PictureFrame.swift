import SwiftUI

/// The place of a picture in a carousel, which has the same format as all others.
///
/// A picture with another format shows as a whole, at the start of a calm surface. A thin line says where a
/// white picture ends on a white page.
struct PictureFrame<Picture: View>: View {
    /// The picture.
    @ViewBuilder let picture: Picture

    /// The width of the place divided by its height, or nothing if every picture keeps its own format.
    @Environment(\.pictureFormat) private var format

    /// The picture with the line over its edge.
    var body: some View {
        place
            .background(.dbf(.surfaceCalm))
            .clipped()
            .overlay {
                Rectangle().strokeBorder(.dbf(.border), lineWidth: DbfTokens.Sizes.borderHairline)
            }
    }

    /// The picture in its place.
    @ViewBuilder private var place: some View {
        if let format {
            Color.clear
                .aspectRatio(format, contentMode: .fit)
                .overlay(alignment: .leading) { picture }
        } else {
            picture
        }
    }
}
