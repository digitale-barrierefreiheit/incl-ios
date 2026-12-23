import UIKit

/// The mark of the current area.
extension UIImage {
    /// Cuts a symbol out of a surface with round ends, so that it stands out by more than its color.
    ///
    /// - Returns: The surface, which takes the color that the bar gives it.
    func onSurface() -> UIImage {
        let surface = CGRect(
            x: 0,
            y: 0,
            width: size.width + 2 * DbfTokens.Sizes.space3,
            height: size.height + DbfTokens.Sizes.space1
        )
        let corner = CGPoint(x: DbfTokens.Sizes.space3, y: DbfTokens.Sizes.space1 / 2)
        let picture = UIGraphicsImageRenderer(size: surface.size).image { _ in
            UIBezierPath(roundedRect: surface, cornerRadius: surface.height / 2).fill()
            draw(at: corner, blendMode: .destinationOut, alpha: 1)
        }
        return picture.withRenderingMode(.alwaysTemplate)
    }
}
