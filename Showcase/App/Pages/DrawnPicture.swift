import SwiftUI

/// A picture that the showcase draws itself, because it brings no photos.
///
/// Like a photo, it looks the same with every text size and in dark mode.
struct DrawnPicture<Drawing: View>: View {
    /// The width of the picture in pixels, which is enough for an iPad.
    private static var pixels: CGFloat { 1_600 }

    /// What the picture shows, in words for VoiceOver.
    let description: String

    /// The width of the drawing, whose height follows from the format of 16 : 9.
    let width: CGFloat

    /// What the picture shows.
    @ViewBuilder let drawing: Drawing

    /// The picture, as soon as it is drawn.
    @State private var picture = UIImage()

    /// The picture, as large as its place.
    var body: some View {
        Image(uiImage: picture)
            .resizable()
            .scaledToFit()
            .accessibilityLabel(description)
            .onAppear(perform: draw)
    }

    /// Draws the picture.
    private func draw() {
        let renderer = ImageRenderer(content: drawing.frame(width: width, height: width * 9 / 16))
        renderer.scale = Self.pixels / width
        if let drawn = renderer.uiImage { picture = drawn }
    }
}
