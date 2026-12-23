import CoreImage.CIFilterBuiltins
import XCTest

/// What people can tell apart on the screen.
extension XCUIElement {
    /// Compares the lightest and the darkest point of the element, such as a word and what is behind it.
    ///
    /// - Returns: The contrast as WCAG 2.2 defines it, from 1 for equal colors to 21 for black on white.
    /// - Throws: An error if there is no picture of the element.
    func contrast() throws -> Float {
        let picture = CIImage(cgImage: try XCTUnwrap(screenshot().image.cgImage))
        let luminance = CIFilter.colorMatrix()
        luminance.inputImage = picture
        luminance.rVector = CIVector(x: 0.2126, y: 0.7152, z: 0.0722, w: 0)
        let extremes = CIFilter.areaMinMaxRed()
        extremes.inputImage = luminance.outputImage
        extremes.extent = picture.extent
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
