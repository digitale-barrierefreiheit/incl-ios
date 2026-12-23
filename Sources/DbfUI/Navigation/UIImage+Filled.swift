import UIKit

/// Symbols that stand out.
extension UIImage {
    /// The symbol cut out of a square with round corners, like the symbols of iOS whose names end with
    /// `square.fill`.
    ///
    /// It takes the color that the bar gives it. The square is hardly larger than the symbol, because the low
    /// bar of a phone that lies on its side makes large pictures small.
    var filled: UIImage {
        let side = max(size.width, size.height) + DbfTokens.Sizes.space1
        let square = CGRect(x: 0, y: 0, width: side, height: side)
        let place = CGPoint(x: (side - size.width) / 2, y: (side - size.height) / 2)
        let picture = UIGraphicsImageRenderer(size: square.size).image { _ in
            UIBezierPath(roundedRect: square, cornerRadius: DbfTokens.Sizes.space2).fill()
            draw(at: place, blendMode: .destinationOut, alpha: 1)
        }
        return picture.withRenderingMode(.alwaysTemplate)
    }
}
