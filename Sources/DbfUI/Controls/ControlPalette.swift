import SwiftUI

/// The colors of a control in one of its states.
struct ControlPalette: Equatable {
    /// The color of the words, and of a symbol beside them.
    let words: DbfColorRole

    /// The color inside the frame.
    var fill = Paint.clear

    /// The color of the frame.
    var frame = Paint.clear

    /// The width of the frame, which grows inward.
    var frameWidth = DbfTokens.Sizes.borderControl
}
