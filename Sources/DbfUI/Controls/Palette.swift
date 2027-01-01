import SwiftUI

/// The colors of a control in one of its states, or of a label such as a badge.
struct Palette: Equatable {
    /// The color of the words, and of a symbol beside them.
    var words: DbfColorRole

    /// The color below the fill, where a control stands on another surface than the page.
    var ground = Paint.clear

    /// The color inside the frame.
    var fill = Paint.clear

    /// The color of the frame.
    var frame = Paint.clear

    /// The width of the frame.
    var frameWidth = DbfTokens.Sizes.borderControl

    /// The color of a second line inside the frame, which sets the frame apart from the fill.
    var innerLine = Paint.clear

    /// Puts the same colors on a surface of their own, through which nothing shines.
    ///
    /// - Parameter surface: The color of the surface.
    /// - Returns: The colors, which are easy to see also on a picture.
    func covering(with surface: DbfColorRole) -> Palette {
        var colors = self
        colors.ground = Paint(surface)
        return colors
    }
}
