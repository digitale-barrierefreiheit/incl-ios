import SwiftUI

/// A picture of a view and of what it draws outside of its bounds.
@MainActor
struct Picture {
    /// The room around the view, in which the picture shows what stands outside of its bounds.
    private static let margin: CGFloat = 20

    /// The picture, with one pixel for each point.
    private let image: CGImage

    /// The colors of all pixels.
    private let colors: Data

    /// Takes a picture.
    ///
    /// - Parameter view: The view.
    init?(of view: some View) {
        let renderer = ImageRenderer(content: view.padding(Self.margin))
        renderer.scale = 1
        guard let drawing = renderer.cgImage, let pixels = drawing.dataProvider?.data else { return nil }
        image = drawing
        colors = pixels as Data
    }

    /// Whether the view draws something at a place.
    ///
    /// - Parameter place: The place in the coordinates of the view, which are negative before and above it.
    /// - Returns: Whether the place has a color.
    func isDrawn(at place: CGPoint) -> Bool {
        let length = image.bitsPerPixel / 8
        let start =
            Int(place.y + Self.margin) * image.bytesPerRow + Int(place.x + Self.margin) * length
        return colors[start..<start + length].contains { $0 != 0 }
    }
}
