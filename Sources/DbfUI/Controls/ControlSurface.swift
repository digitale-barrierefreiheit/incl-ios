import SwiftUI

/// Puts the words of a control on a surface that is large enough for every finger.
struct ControlSurface: ViewModifier {
    /// The colors of the control.
    let palette: ControlPalette

    /// The outline of the control.
    let shape: RoundedEnds

    /// The size below which the control never shrinks.
    var smallestSize = CGSize(width: DbfTokens.Sizes.targetIos, height: DbfTokens.Sizes.targetIos)

    /// Draws the surface behind the words and the frame around them.
    ///
    /// - Parameter content: The words, with the room that they need on each side.
    /// - Returns: The control.
    func body(content: Content) -> some View {
        content
            .foregroundStyle(palette.words)
            .padding(DbfTokens.Sizes.borderControl)
            .frame(minWidth: smallestSize.width, minHeight: smallestSize.height)
            .background { shape.fill(palette.fill) }
            .overlay { shape.strokeBorder(palette.frame, lineWidth: palette.frameWidth) }
            .contentShape(Rectangle())
            .fadingColors(with: palette)
    }
}
