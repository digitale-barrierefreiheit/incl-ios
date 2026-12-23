import DbfDesign
import SwiftUI

/// Makes a text area high enough for a number of lines, also while people have written less.
///
/// The system alone would forget the room between these lines: of five of them, only four would fit.
struct RoomForRows: ViewModifier {
    /// How many lines have room at least.
    let rows: Int

    /// The font of the text.
    @StyledFont(.body) private var font: Font

    /// Adds the room below the text.
    ///
    /// - Parameter content: The text area.
    /// - Returns: The text area, which grows with what people write.
    func body(content: Content) -> some View {
        content
            .lineLimit(rows...)
            .frame(minHeight: _font.height(ofLines: rows), alignment: .top)
    }
}
