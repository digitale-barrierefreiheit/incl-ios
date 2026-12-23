import SwiftUI
import UIKit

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
        var drawing: UIImage?
        ImageRenderer(content: view.padding(Self.margin)).render { size, draw in
            drawing = Self.drawing(of: size, with: draw)
        }
        guard let bitmap = drawing?.cgImage, let pixels = bitmap.dataProvider?.data else { return nil }
        image = bitmap
        colors = pixels as Data
    }

    /// Draws a picture at once, while a renderer would finish its own one later.
    ///
    /// - Parameters:
    ///   - size: The size of the picture.
    ///   - draw: What draws the view. It counts from the lower edge of the picture upward.
    /// - Returns: The picture.
    private static func drawing(of size: CGSize, with draw: (CGContext) -> Void) -> UIImage {
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.preferredRange = .standard
        return UIGraphicsImageRenderer(size: size, format: format).image { picture in
            picture.cgContext.translateBy(x: 0, y: size.height)
            picture.cgContext.scaleBy(x: 1, y: -1)
            draw(picture.cgContext)
        }
    }

    /// Whether the view draws something at a place.
    ///
    /// - Parameter place: The place in the coordinates of the view, which are negative before and above it.
    /// - Returns: Whether the place has a color.
    func isDrawn(at place: CGPoint) -> Bool {
        opacity(at: place) > 0
    }

    /// Measures how completely the view covers a place.
    ///
    /// - Parameter place: The place in the coordinates of the view, which are negative before and above it.
    /// - Returns: An opacity from 0, where the view draws nothing, to 1, where nothing shines through.
    func opacity(at place: CGPoint) -> Double {
        let length = image.bitsPerPixel / 8
        let start = Int(place.y + Self.margin) * image.bytesPerRow + Int(place.x + Self.margin) * length
        return Double(colors[start + length - 1]) / 255
    }
}
