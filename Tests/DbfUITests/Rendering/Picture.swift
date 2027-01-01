import SwiftUI
import UIKit

/// A picture of a view and of what it draws outside of its bounds.
@MainActor
struct Picture {
    /// The room around the view, in which the picture shows what stands outside of its bounds.
    private static let margin: CGFloat = 20

    /// The picture.
    private let image: CGImage

    /// How fine the picture is.
    private let pixelsPerPoint: CGFloat

    /// The colors of all pixels.
    private let colors: Data

    /// Takes a picture.
    ///
    /// - Parameters:
    ///   - view: The view.
    ///   - pixelsPerPoint: How fine the picture is.
    init?(of view: some View, pixelsPerPoint: CGFloat = 1) {
        var drawing: UIImage?
        let renderer = ImageRenderer(content: view.padding(Self.margin))
        renderer.scale = pixelsPerPoint
        renderer.render { size, draw in
            drawing = Self.drawing(of: size, pixelsPerPoint: pixelsPerPoint, with: draw)
        }
        guard let bitmap = drawing?.cgImage, let pixels = bitmap.dataProvider?.data else { return nil }
        image = bitmap
        colors = pixels as Data
        self.pixelsPerPoint = pixelsPerPoint
    }

    /// Draws a picture at once, while a renderer would finish its own one later.
    ///
    /// - Parameters:
    ///   - size: The size of the picture.
    ///   - pixelsPerPoint: How fine the picture is.
    ///   - draw: What draws the view. It counts from the lower edge of the picture upward.
    /// - Returns: The picture.
    private static func drawing(
        of size: CGSize,
        pixelsPerPoint: CGFloat,
        with draw: (CGContext) -> Void
    ) -> UIImage {
        let format = UIGraphicsImageRendererFormat()
        format.scale = pixelsPerPoint
        format.preferredRange = .standard
        return UIGraphicsImageRenderer(size: size, format: format).image { picture in
            picture.cgContext.translateBy(x: 0, y: size.height)
            picture.cgContext.scaleBy(x: 1, y: -1)
            draw(picture.cgContext)
        }
    }

    /// Whether nobody can tell this picture from another one.
    ///
    /// - Parameter other: The other picture.
    /// - Returns: Whether all pixels have the same colors.
    func looksLike(_ other: Picture) -> Bool {
        colors == other.colors
    }

    /// Measures how much of the height of this picture looks different in another one.
    ///
    /// - Parameter other: The other picture.
    /// - Returns: The height in points, or nothing if the pictures have different sizes.
    func heightOfDifference(to other: Picture) -> CGFloat? {
        let length = image.bytesPerRow
        guard colors.count == other.colors.count, length == other.image.bytesPerRow else { return nil }
        let rows = stride(from: 0, to: colors.count, by: length).filter { start in
            let row = start..<min(start + length, colors.count)
            return colors[row] != other.colors[row]
        }
        return CGFloat(rows.count) / pixelsPerPoint
    }

    /// Whether the view draws something at a place.
    ///
    /// - Parameter place: The place in the coordinates of the view, which are negative before and above it.
    /// - Returns: Whether the place has a color.
    func isDrawn(at place: CGPoint) -> Bool {
        opacity(at: place) > 0
    }

    /// Whether the view draws something in an area.
    ///
    /// - Parameter area: The area in the coordinates of the view.
    /// - Returns: Whether any place in it has a color.
    func isDrawn(in area: CGRect) -> Bool {
        let step = 1 / pixelsPerPoint
        return stride(from: area.minY, to: area.maxY, by: step).contains { row in
            stride(from: area.minX, to: area.maxX, by: step).contains { column in
                isDrawn(at: CGPoint(x: column, y: row))
            }
        }
    }

    /// Measures how completely the view covers a place.
    ///
    /// - Parameter place: The place in the coordinates of the view, which are negative before and above it.
    /// - Returns: An opacity from 0, where the view draws nothing, to 1, where nothing shines through.
    func opacity(at place: CGPoint) -> Double {
        let length = image.bitsPerPixel / 8
        let row = Int((place.y + Self.margin) * pixelsPerPoint)
        let column = Int((place.x + Self.margin) * pixelsPerPoint)
        return Double(colors[row * image.bytesPerRow + column * length + length - 1]) / 255
    }
}
