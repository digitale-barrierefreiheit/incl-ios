import CoreImage.CIFilterBuiltins
import XCTest

/// What people can tell apart on the screen.
extension XCUIElement {
    /// Compares the lightest and the darkest point of the element, such as a word and what is behind it.
    ///
    /// - Parameter margin: How much at the left edge does not count, such as a symbol before the word.
    /// - Returns: The contrast as WCAG 2.2 defines it, from 1 for equal colors to 21 for black on white.
    /// - Throws: An error if there is no picture of the element.
    func contrast(without margin: CGFloat = 0) throws -> Float {
        let image = screenshot().image.upright
        let picture = CIImage(cgImage: try XCTUnwrap(image.cgImage))
        let luminance = CIFilter.colorMatrix()
        luminance.inputImage = picture
        luminance.rVector = CIVector(x: 0.2126, y: 0.7152, z: 0.0722, w: 0)
        let extremes = CIFilter.areaMinMaxRed()
        extremes.inputImage = luminance.outputImage
        extremes.extent = picture.extent.divided(atDistance: margin * image.scale, from: .minXEdge).remainder
        let point = CGRect(x: 0, y: 0, width: 1, height: 1)
        var color = SIMD4<Float>()
        CIContext().render(
            try XCTUnwrap(extremes.outputImage),
            toBitmap: &color,
            rowBytes: MemoryLayout.size(ofValue: color),
            bounds: point,
            format: .RGBAf,
            colorSpace: nil
        )
        return (color.y + 0.05) / (color.x + 0.05)
    }
}

/// Pictures of a device, however somebody holds it.
extension UIImage {
    /// The picture with its points in the order in which people see them.
    ///
    /// If a device lies on its side, its pictures keep the order of an upright one, and only tell how to turn
    /// them.
    fileprivate var upright: UIImage {
        UIGraphicsImageRenderer(size: size, format: imageRendererFormat).image { _ in draw(at: .zero) }
    }
}
