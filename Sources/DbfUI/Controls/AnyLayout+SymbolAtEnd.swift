import SwiftUI

/// Arrangements of words with a symbol behind them.
extension AnyLayout {
    /// Sets the symbol at the end of the row, or below the words where a line has little room, so that long
    /// words have the whole line.
    ///
    /// - Parameters:
    ///   - isRoomScarce: Whether the words need the room of the symbol.
    ///   - gap: The room between the words and the symbol.
    /// - Returns: The arrangement of both.
    static func symbolAtEnd(isRoomScarce: Bool, gap: CGFloat) -> AnyLayout {
        isRoomScarce
            ? AnyLayout(VStackLayout(alignment: .trailing, spacing: gap))
            : AnyLayout(HStackLayout(spacing: gap))
    }
}
